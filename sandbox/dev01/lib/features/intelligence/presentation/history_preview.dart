import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../../workout/application/sample_workout.dart';
import '../../workout/domain/training_values.dart';
import '../domain/sample_evidence.dart';
import '../domain/sample_metrics.dart';
import '../../workout/presentation/session_lifecycle_preview.dart';

class HistoryPreview extends StatefulWidget {
  const HistoryPreview({super.key, required this.history, required this.onOpen});
  final SampleHistory history;
  final ValueChanged<int> onOpen;
  @override
  State<HistoryPreview> createState()=>_HistoryPreviewState();
}
class _HistoryPreviewState extends State<HistoryPreview> {
  FixtureHistoryFilter _filter=FixtureHistoryFilter.all;
  @override
  Widget build(BuildContext context) {
    final history=widget.history;
    final visible=filterHistory(history,_filter);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    const PreviewNotice(title: 'Riwayat dalam memori', message: 'Urutan sesi fixture, bukan kalender atau durable history. Hilang saat reset atau restart.'),
    LabSelection<FixtureHistoryFilter>(label:'Filter riwayat (tampilan saja)',selected:_filter,
      options:const {FixtureHistoryFilter.all:'Semua sesi',FixtureHistoryFilter.unresolved:'Ada slot partial/skip/pending',FixtureHistoryFilter.corrected:'Pernah dikoreksi'},
      onSelected:(v)=>setState(()=>_filter=v)),
    Text('${visible.length}/${history.sessions.length} sesi ditampilkan'),
    if (visible.isEmpty) const LabStateSurface(state: LabState.empty),
    for (final session in visible.reversed)
      PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text('Sesi contoh ${session.sequence} · rev ${history.revisionFor(session.sequence)}'),
        Text('Lengkap: ${session.count(SetOutcome.complete)} · Sebagian: ${session.count(SetOutcome.partial)}'),
        Text('Dilewati: ${session.count(SetOutcome.skipped)} · Belum dicatat: ${session.pending}'),
        LabAction(label: 'Lihat sesi contoh ${session.sequence}', primary: false, onPressed: () => widget.onOpen(session.sequence)),
      ])),
  ]);
  }
}

class HistoryDetails extends StatelessWidget {
  const HistoryDetails({super.key, required this.history, required this.sequence});
  final SampleHistory history;
  final int? sequence;
  @override
  Widget build(BuildContext context) {
    final session = sequence == null ? null : history.find(sequence!);
    if (session == null) return const LabStateSurface(state: LabState.empty);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text('Sesi contoh ${session.sequence} · revisi efektif ${history.revisionFor(session.sequence)}'),
      Text('Snapshot tersimpan di memori: ${history.revisionsFor(session.sequence).length} versi termasuk asli.'),
      SessionNotesSummary(notes: session.notes),
      for (final target in session.roster)
        PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(sampleSlotLabel(target)),
          Text('Target tetap: ${target.label}'),
          Text('Status: ${session.actuals[target.id]?.outcome.name ?? 'pending'}'),
          if (target.mode == ExecutionMode.sharedExternal && session.actuals[target.id] != null && session.actuals[target.id]!.outcome != SetOutcome.skipped)
            Text('RIR contoh: ${session.actuals[target.id]!.rir ?? 'Belum diketahui'}'),
          if (session.actuals[target.id]?.outcome != SetOutcome.skipped)
            for (final field in fieldsByMode[target.mode]!) ...[
              Text('${fieldLabel(field)}: ${session.actuals[target.id]?.fields[field]?.toString() ?? 'Belum diketahui'}'),
              if (history.revisionsFor(session.sequence).first.actuals[target.id]?.fields[field] != session.actuals[target.id]?.fields[field])
                Text('Asli: ${history.revisionsFor(session.sequence).first.actuals[target.id]?.fields[field]?.toString() ?? 'Belum diketahui'}'),
            ],
        ])),
    ]);
  }
}

class CorrectionPreview extends StatefulWidget {
  const CorrectionPreview({super.key, required this.history, required this.sequence, required this.onCorrect});
  final SampleHistory history;
  final int? sequence;
  final bool Function(int, int, String, Field, int) onCorrect;
  @override
  State<CorrectionPreview> createState() => _CorrectionPreviewState();
}
class _CorrectionPreviewState extends State<CorrectionPreview> {
  final _value = TextEditingController();
  final _focus = FocusNode();
  String? _slot;
  Field? _field;
  int? _expected;
  String? _message;
  @override
  void dispose() { _value.dispose(); _focus.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final sequence = widget.sequence;
    final session = sequence == null ? null : widget.history.find(sequence);
    if (session == null) return const LabStateSurface(state: LabState.empty);
    final eligible = session.actuals.entries.where((e) => e.value.fields.values.any((v) => v != null));
    final current = _slot == null ? null : session.actuals[_slot];
    final stale = _expected != null && _expected != widget.history.revisionFor(sequence!);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Koreksi fakta contoh', message: 'Hanya fakta yang sudah diketahui; target dan urutan sesi tetap, snapshot asli dipertahankan.'),
      LabSelection<String>(label: 'Slot observasi', selected: _slot,
        options: {for (final e in eligible) e.key: sampleSlotLabel(e.value.target)},
        onSelected: (slot) => setState(() {
          _slot = slot; _field = null; _expected = null; _value.clear(); _message = null;
        })),
      if (current != null)
        LabSelection<Field>(label: 'Field yang dikoreksi', selected: _field,
          options: {for (final e in current.fields.entries) if (e.value != null) e.key: fieldLabel(e.key)},
          onSelected: (field) => setState(() {
            _field = field; _expected = widget.history.revisionFor(sequence!);
            _value.text = current.fields[field].toString(); _message = null;
          })),
      if (_field != null) ...[
        Text('Nilai sebelum: ${current?.fields[_field]} · revisi $_expected'),
        LabInput(label: 'Nilai baru · ${fieldLabel(_field!)}', controller: _value, focusNode: _focus,
          keyboardType: TextInputType.number, onChanged: (_) => setState(() => _message = null)),
        LabAction(label: 'Konfirmasi revisi contoh',
          state: stale ? LabActionState.unavailable : LabActionState.ready,
          reason: stale ? 'Revisi berubah; pilih ulang field.' : null,
          onPressed: stale ? null : () {
            final value = parseWhole(_value.text);
            if (value == null) {
              setState(() => _message = 'Isi bilangan bulat nonnegatif yang valid.'); _focus.requestFocus(); return;
            }
            final ok = widget.onCorrect(sequence!, _expected!, _slot!, _field!, value);
            if (!mounted) return;
            setState(() {
              _message = ok ? 'Revisi contoh dicatat dalam memori; asli tetap ada.' : 'Tidak ada perubahan atau revisi sudah tidak berlaku.';
              if (ok) { _field = null; _expected = null; _value.clear(); }
            });
          }),
      ],
      if (_message != null) Semantics(liveRegion: true, child: Text(_message!)),
    ]);
  }
}

class SampleMetricsPreview extends StatefulWidget {
  const SampleMetricsPreview({super.key, required this.history});
  final SampleHistory history;
  @override
  State<SampleMetricsPreview> createState() => _SampleMetricsPreviewState();
}
class _SampleMetricsPreviewState extends State<SampleMetricsPreview> {
  String _slot = 'sample-1';
  int _window=0;
  @override
  Widget build(BuildContext context) {
    final allRows = slotEvidence(widget.history.sessions, _slot);
    final rows = latestFixtureRows(allRows,_window==0?null:_window);
    final report = FixtureSlotReport(rows);
    final deltas = adjacentRepDeltas(rows);
    final complete = rows.where((r) => r.coverage == ObservationCoverage.complete).length;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Analytics deskriptif contoh', message: 'Aritmetika eksak per slot, bukan volume resistance yang direview, PR atau keputusan progres.'),
      LabSelection<String>(label: 'Slot', selected: _slot,
        options: {for (final t in expandedSampleTargets) t.id: sampleSlotLabel(t)},
        onSelected: (slot) => setState(() => _slot = slot)),
      LabSelection<int>(label:'Rentang urutan sesi (bukan periode kalender)',selected:_window,
        options:const {0:'Semua',3:'3 sesi terakhir',6:'6 sesi terakhir'},onSelected:(v)=>setState(()=>_window=v)),
      Text('${rows.length}/${allRows.length} sesi · filter tidak mengubah evidence assistant'),
      LabSectionList(title:'Cakupan slot dalam rentang',rows:[
        for(final c in ObservationCoverage.values)Text('${coverageLabel(c)}: ${report.coverage[c]}'),
        if(report.rirApplicable>0)Text('RIR subjektif (complete shared-external fixture): ${report.rirMedianTwice==null?'Tidak tersedia':'${report.rirMedianTwice}/2'} · ${report.rirValues.length}/${report.rirApplicable} diketahui'),
      ]),
      LabMetricCard(label: 'Field lengkap', value: complete.toString(), unit: 'sesi',
        contextLabel: 'Cakupan fixture · bukan work-set eligibility', coverage: '$complete / ${rows.where((r) => r.inRoster).length} sesi ber-roster · ${rows.length} total'),
      if (rows.isEmpty) const LabStateSurface(state: LabState.empty),
      for (final row in rows)
        PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text('Sesi ${row.sequence} · ${coverageLabel(row.coverage)}'),
          if (row.actual != null)
            for (final e in row.actual!.fields.entries)
              Text('${fieldLabel(e.key)}: ${e.value ?? 'Belum diketahui'}'),
          Text('Aritmetika eksternal: ${externalGramReps(row.actual)?.toString() ?? 'Tidak tersedia'} gram-reps'),
        ])),
      LabSectionList(title:'Perbandingan dua sesi terakhir · slot dan massa fixture sama',rows:[
        if(deltas.isEmpty) const Text('Tidak tersedia: perlu dua observasi bersebelahan lengkap dengan massa sama. Gap tidak diabaikan.'),
        for(final d in deltas) Text('${fieldLabel(d.field)}: ${d.before} → ${d.after} · delta ${d.delta}'),
        const Text('Deskriptif saja; bukan bukti comparability, PR atau progression.'),
      ]),
      const Text('Tidak ada agregat lintas mode, estimasi 1RM, PR, atau gap yang diisi dengan nol.'),
    ]);
  }
}
