import 'package:flutter/material.dart';
import '../../../core/design/app_tokens.dart';
import '../../../core/design/lab_components.dart';

enum _GalleryTab { controls, training, feedback, metrics }

/// Reviewer-only route. All interactions are local, synthetic, and reversible.
class ComponentGallery extends StatefulWidget {
  const ComponentGallery({super.key});
  @override
  State<ComponentGallery> createState() => _ComponentGalleryState();
}

class _ComponentGalleryState extends State<ComponentGallery> {
  _GalleryTab _tab = _GalleryTab.controls;
  final _input = TextEditingController();
  final _focus = FocusNode();
  String? _error;
  String? _selection;
  String _feedback = 'Belum ada interaksi contoh.';
  bool _busy = false;
  bool _stale = false;
  int? _seconds = 90;
  LabState _state = LabState.unknown;

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _validate() {
    // Syntax exercise only: no unit conversion, real domain limits or persistence.
    final valid = RegExp(r'^[0-9]+([.,][0-9]+)?$').hasMatch(_input.text);
    setState(() {
      _error = valid ? null : 'Isi angka contoh, misalnya 5,5.';
      _feedback = valid ? 'Format contoh diterima. Tidak ada set tersimpan.' : 'Periksa input contoh.';
    });
    if (!valid) _focus.requestFocus();
  }

  Future<void> _reset() async {
    final accepted = await showLabChoiceDialog(context,
      title: 'Reset contoh?',
      message: 'Hanya mengosongkan state gallery di memori.',
      confirmLabel: 'Reset contoh');
    if (!mounted || !accepted) return;
    _input.clear();
    _focus.unfocus();
    setState(() {
      _error = null; _selection = null; _busy = false;
      _stale = false; _seconds = 90; _state = LabState.unknown;
      _feedback = 'Contoh direset. Tidak ada data aplikasi yang dihapus.';
    });
  }

  Widget _status() => Semantics(liveRegion: true, child: Text(_feedback));

  List<Widget> _controls() => [
    LabInput(label: 'Beban contoh', unit: 'kg', controller: _input, focusNode: _focus,
      error: _error, keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: (_) => setState(() => _error = null)),
    LabAction(label: 'Validasi contoh', onPressed: _validate),
    LabSelection<String>(label: 'Mode contoh · opsional',
      options: const {'shared': 'Shared', 'unilateral': 'Unilateral', 'timed': 'Timed'},
      selected: _selection, onSelected: (value) => setState(() => _selection = value)),
    LabAction(label: 'Simulasi proses', onPressed: () => setState(() => _busy = true),
      state: _busy ? LabActionState.busy : LabActionState.ready),
    LabAction(label: 'Akhiri simulasi proses', primary: false,
      onPressed: _busy ? () => setState(() => _busy = false) : null,
      state: _busy ? LabActionState.ready : LabActionState.unavailable,
      reason: _busy ? null : 'Tidak ada proses contoh.'),
    LabAction(label: 'Buka dialog reset contoh', primary: false, onPressed: _reset),
    _status(),
  ];

  List<Widget> _training() => [
    LabSessionCard(name: 'Full Body A', contextLabel: 'Minggu 1 · Adaptation',
      status: 'Contoh terencana, bukan sesi aktif',
      onView: () => setState(() => _feedback = 'Contoh sesi dilihat. Tidak dimulai.')),
    const LabExerciseFocus(name: 'Goblet Squat', mode: 'Shared implement',
      target: '8–12 reps (contoh)', previous: '5 kg × 12 reps (contoh)'),
    LabSetEntry(fields: [
      LabInput(label: 'Beban contoh', unit: 'kg', controller: _input, focusNode: _focus,
        error: _error, keyboardType: const TextInputType.numberWithOptions(decimal: true),
        onChanged: (_) => setState(() => _error = null)),
    ], action: LabAction(label: 'Validasi draft contoh', onPressed: _validate)),
    const LabSessionOverview(items: [
      LabRosterItem('Warmup', LabRosterState.pending),
      LabRosterItem('Goblet Squat', LabRosterState.partial),
      LabRosterItem('Cooldown', LabRosterState.pending),
    ]),
    LabTimer(remainingSeconds: _seconds,
      onAdjust: () => setState(() => _seconds = 90),
      onSkip: () => setState(() => _feedback = 'Contoh istirahat dilewati; tidak ada sesi nyata.')),
    LabAction(label: 'Simulasi waktu tidak pasti', primary: false,
      onPressed: () => setState(() => _seconds = null)),
    LabDecisionDelta(before: '5 kg', after: '6 kg', evidence: 'Fixture saja',
      scope: 'Usulan contoh · bukan prescription', stale: _stale,
      onAccept: () => setState(() => _feedback = 'Contoh diterima; tidak diterapkan.'),
      onDecline: () => setState(() => _feedback = 'Contoh ditolak.'),
      onDefer: () => setState(() => _feedback = 'Contoh ditunda.')),
    LabAction(label: 'Simulasi konteks berubah', primary: false,
      onPressed: () => setState(() => _stale = true)),
    _status(),
  ];

  List<Widget> _states() => [
    LabSelection<LabState>(label: 'State presentasi',
      options: {for (final value in LabState.values) value: value.name},
      selected: _state, onSelected: (value) => setState(() => _state = value)),
    LabStateSurface(state: _state),
    const PreviewNotice(title: 'Info', message: 'Contoh pesan informasi.'),
    const PreviewNotice(title: 'Success visual', message: 'Token warna saja, bukan bukti simpan.', tone: NoticeTone.success),
    const PreviewNotice(title: 'Warning', message: 'Contoh perhatian.', tone: NoticeTone.warning),
    const PreviewNotice(title: 'Danger', message: 'Contoh kondisi ditahan.', tone: NoticeTone.danger),
  ];

  List<Widget> _metrics() => const [
    LabMetricCard(label: 'Repetisi contoh', value: '12', unit: 'reps',
      contextLabel: 'Shared implement · beban sama', coverage: '3 observasi sintetis'),
    LabMetricCard(label: 'Hasil belum tersedia', value: null, unit: 'reps',
      contextLabel: 'Tidak dibandingkan', coverage: 'Cakupan tidak diketahui'),
    LabCountChart(maximum: 15, unit: 'reps', points: [
      LabChartPoint('Sesi A', 8), LabChartPoint('Sesi B', null), LabChartPoint('Sesi C', 12),
    ]),
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Komponen DEV02')),
    body: SafeArea(child: PreviewPage(title: 'Graphite & Volt', children: [
      const PreviewNotice(title: 'Gallery sintetis',
        message: 'Bukan layar latihan nyata. Jangan masukkan data pribadi.'),
      LabSelection<_GalleryTab>(label: 'Kategori komponen',
        options: const {
          _GalleryTab.controls: 'Kontrol', _GalleryTab.training: 'Latihan',
          _GalleryTab.feedback: 'Status', _GalleryTab.metrics: 'Metrik',
        },
        selected: _tab, onSelected: (tab) {
          _focus.unfocus();
          setState(() { _tab = tab; _error = null; });
        }),
      ...switch (_tab) {
        _GalleryTab.controls => _controls(),
        _GalleryTab.training => _training(),
        _GalleryTab.feedback => _states(),
        _GalleryTab.metrics => _metrics(),
      },
    ])),
    // Independent of the synthetic busy state. No physical workout exists.
    bottomNavigationBar: SafeArea(child: Padding(
      padding: const EdgeInsets.all(AppTokens.spaceSm),
      child: LabSafetyStop(label: 'Stop simulasi', onStop: () {
        _focus.unfocus();
        setState(() {
          _busy = false; _seconds = null;
          _feedback = 'Simulasi dihentikan. Tidak ada aktivitas atau simpan nyata.';
          _tab = _GalleryTab.controls;
        });
      }),
    )),
  );
}
