import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../application/sample_workout.dart';
import '../domain/training_values.dart';

class ActiveSample extends StatelessWidget {
  const ActiveSample({super.key, required this.workout, required this.onSelect, this.actions = const []});
  final SampleWorkout workout;
  final ValueChanged<String> onSelect;
  final List<Widget> actions;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      PreviewNotice(title: '${workout.targets.length} slot logger sintetis',
        message: 'Roster dibekukan untuk sesi contoh. Bukan profil gerakan yang direview atau roster program lengkap. Tidak ada durable save.'),
      LabExerciseFocus(name: sampleExerciseName(workout.target.exerciseId),
        mode: workout.target.mode.name, target: workout.target.label,
        previous: null),
      Text('Slot dipilih: ${sampleSlotLabel(workout.target)}'),
      ...actions,
      ExpansionTile(key: const PageStorageKey('active-session-coverage'),
        title: const Text('Pilih slot & lihat cakupan sesi'), children: [
        LabSelection<String>(label: 'Pilih slot contoh', selected: workout.target.id,
          options: {for (final t in workout.targets) t.id: sampleSlotLabel(t)}, onSelected: onSelect),
        for (final t in workout.targets)
          Text('${sampleSlotLabel(t)}: ${workout.actuals[t.id]?.outcome.name ?? 'pending'}${workout.hasDraftFor(t.id) ? ' · Draft belum dicatat' : ''}'),
      ]),
    ],
  );
}

class SampleSetEditor extends StatefulWidget {
  const SampleSetEditor({super.key, required this.workout, required this.onEdit,
    required this.onRecord, required this.onSkip, required this.onDiscard, this.onRir});
  final SampleWorkout workout;
  final bool Function(Field, String) onEdit;
  final RecordResult Function() onRecord;
  final bool Function() onSkip;
  final VoidCallback onDiscard;
  final bool Function(String)? onRir;
  @override
  State<SampleSetEditor> createState() => _SampleSetEditorState();
}
class _SampleSetEditorState extends State<SampleSetEditor> {
  final _controllers = <Field, TextEditingController>{};
  final _focus = <Field, FocusNode>{};
  String? _message;
  final _rir = TextEditingController();
  final _rirFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _rir.text = widget.workout.rirDraft;
    for (final field in fieldsByMode[widget.workout.target.mode]!) {
      _controllers[field] = TextEditingController(text: widget.workout.draft[field] ?? '');
      _focus[field] = FocusNode();
    }
  }
  @override
  void dispose() {
    for (final c in _controllers.values) { c.dispose(); }
    for (final f in _focus.values) { f.dispose(); }
    _rir.dispose(); _rirFocus.dispose();
    super.dispose();
  }

  void _record() {
    final result = widget.onRecord();
    if (!mounted) return;
    setState(() {
      _message = switch (result) {
        RecordResult.recorded => 'Dicatat dalam memori contoh; bukan durable save.',
        RecordResult.invalid => 'Periksa bilangan bulat nonnegatif; kosong berarti unknown.',
        RecordResult.empty => 'Belum ada observasi baru.',
        RecordResult.terminal => 'Slot sudah terminal.',
        RecordResult.blocked => 'Konteks tidak mengizinkan pencatatan.',
      };
    });
    if (result == RecordResult.recorded) {
      for (final c in _controllers.values) { c.clear(); }
      _rir.clear();
    } else if (result == RecordResult.invalid) {
      for (final entry in _controllers.entries) {
        if (entry.value.text.isNotEmpty && parseWhole(entry.value.text) == null) {
          _focus[entry.key]!.requestFocus(); break;
        }
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    final actual = widget.workout.actual;
    final terminal = actual?.outcome == SetOutcome.complete || actual?.outcome == SetOutcome.skipped;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(sampleSlotLabel(widget.workout.target)),
      Text('Target: ${widget.workout.target.label}'),
      const Text('Masukkan bilangan bulat contoh dalam unit yang tertera. Kosong = unknown.'),
      if (actual != null) ...[
        Text('Status dalam memori: ${actual.outcome.name}'),
        for (final e in actual.fields.entries)
          if (e.value != null) Text('${fieldLabel(e.key)}: ${e.value} (contoh tercatat)'),
      ],
      if (actual?.rir != null) Text('RIR contoh: ${actual!.rir} (subjektif)'),
      if (!terminal) ...[
        LabSetEntry(fields: [
          for (final field in fieldsByMode[widget.workout.target.mode]!)
            if (actual?.fields[field] == null)
              LabInput(label: fieldLabel(field), controller: _controllers[field]!, focusNode: _focus[field]!,
                keyboardType: TextInputType.number, onChanged: (value) {
                  if (!widget.onEdit(field, value)) {
                    final c = _controllers[field]!;
                    c.text = widget.workout.draft[field] ?? '';
                  }
                  setState(() => _message = widget.workout.draft[field] == value ? null : 'Input tidak diterima pada konteks atau batas representasi ini.');
                }),
        if (widget.onRir != null && widget.workout.target.mode == ExecutionMode.sharedExternal && actual?.rir == null)
          ExpansionTile(key: const PageStorageKey('set-rir-detail'),
            title: const Text('Detail opsional · RIR'), children: [
            const Text('Perkiraan repetisi tersisa, bukan tes maksimum. Kosong = unknown. Tidak memengaruhi kelengkapan field atau rekomendasi.'),
            LabInput(label:'RIR contoh',controller:_rir,focusNode:_rirFocus,keyboardType:TextInputType.number,
              onChanged:(value){final ok=widget.onRir!(value);if(!ok)_rir.text=widget.workout.rirDraft;
                setState(()=>_message=ok?null:'RIR: isi bilangan bulat nonnegatif atau kosong.');}),
          ]),
        ], action: LabAction(label: 'Catat observasi contoh', onPressed: _record)),
        LabAction(label: 'Buang draft contoh', primary: false, onPressed: () {
          widget.onDiscard();
          for (final c in _controllers.values) { c.clear(); }
          _rir.clear();
          setState(() => _message = 'Draft contoh dibuang.');
        }),
        LabAction(label: 'Lewati slot contoh', primary: false,
          onPressed: actual == null && !widget.workout.hasDraftFor(widget.workout.target.id) ? () {
            final skipped = widget.onSkip();
            setState(() => _message = skipped ? 'Slot contoh dilewati, bukan nol repetisi.' : 'Skip tidak tersedia.');
          } : null,
          state: actual == null && !widget.workout.hasDraftFor(widget.workout.target.id)
            ? LabActionState.ready : LabActionState.unavailable,
          reason: 'Skip hanya untuk slot tanpa observasi atau draft.'),
      ],
      if (_message != null) Semantics(liveRegion: true, child: Text(_message!)),
    ]);
  }
}
