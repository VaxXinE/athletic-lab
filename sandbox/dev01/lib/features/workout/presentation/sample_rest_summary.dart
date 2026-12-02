import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../application/sample_workout.dart';
import '../domain/sample_rest.dart';
import '../domain/training_values.dart';

class RestDemo extends StatefulWidget {
  const RestDemo({super.key, required this.rest, required this.now,
    required this.onStart, required this.onSkip, required this.onReview});
  final SampleRest rest;
  final int Function() now;
  final VoidCallback onStart, onSkip, onReview;
  @override
  State<RestDemo> createState() => _RestDemoState();
}
class _RestDemoState extends State<RestDemo> {
  Timer? _ticker;
  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (mounted && widget.rest.state == SampleRestState.running) setState(() {});
    });
  }
  @override
  void dispose() { _ticker?.cancel(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    final remaining = widget.rest.remainingAt(widget.now());
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Demo timer terpisah',
        message: 'Mulai eksplisit untuk fixture 90 detik. Tidak terkait konfirmasi durable atau aturan istirahat nyata.'),
      if (widget.rest.slotId != null)
        Text('Slot asal: ${widget.rest.slotId} · ${widget.rest.observed ? 'Ada actual contoh saat mulai' : 'Belum ada actual saat mulai'}'),
      if (widget.rest.state == SampleRestState.running && remaining != null)
        LabTimer(remainingSeconds: remaining, onAdjust: widget.onReview, onSkip: widget.onSkip)
      else ...[
        if (widget.rest.state == SampleRestState.uncertain || widget.rest.state == SampleRestState.running)
          const LabStateSurface(state: LabState.timerUncertain)
        else
          Text(widget.rest.state == SampleRestState.skipped ? 'Demo istirahat dilewati' : 'Timer contoh belum dimulai'),
        if (widget.rest.state == SampleRestState.uncertain)
          const Text('Waktu sebelumnya tidak diketahui; mulai ulang membuat timer contoh baru, bukan melanjutkan waktu lama.'),
        if (widget.rest.state == SampleRestState.running)
          LabAction(label: 'Tinjau ulang timer contoh', onPressed: widget.onReview)
        else
          LabAction(label: widget.rest.state == SampleRestState.uncertain
            ? 'Mulai ulang timer contoh 90 detik' : 'Mulai timer contoh 90 detik', onPressed: widget.onStart),
      ],
      if (remaining == 0) const Text('Waktu contoh mencapai nol. Tidak ada auto-start atau cue.'),
    ]);
  }
}

class SampleSummary extends StatelessWidget {
  const SampleSummary({super.key, required this.workout});
  final SampleWorkout workout;
  @override
  Widget build(BuildContext context) {
    final records = workout.actuals;
    int count(SetOutcome outcome) => records.values.where((r) => r.outcome == outcome).length;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Sesi contoh berakhir',
        message: 'Ringkasan hanya dari slot dalam memori. Bukan catatan workout durable atau bukti progres.'),
      LabSectionList(title: 'Cakupan ${workout.targets.length} slot contoh', rows: [
        Text('Lengkap: ${count(SetOutcome.complete)}'),
        Text('Sebagian: ${count(SetOutcome.partial)}'),
        Text('Dilewati: ${count(SetOutcome.skipped)}'),
        Text('Belum dicatat: ${workout.targets.length - records.length}'),
      ]),
      for (final target in workout.targets)
        PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(sampleSlotLabel(target)),
          Text('Target: ${target.label}'),
          Text('Status: ${records[target.id]?.outcome.name ?? 'pending'}'),
          if (target.mode == ExecutionMode.sharedExternal && records[target.id] != null && records[target.id]!.outcome != SetOutcome.skipped)
            Text('RIR contoh: ${records[target.id]!.rir ?? 'Belum diketahui'}'),
          if (records[target.id]?.outcome != SetOutcome.skipped)
            for (final field in fieldsByMode[target.mode]!)
              Text('${fieldLabel(field)}: ${records[target.id]?.fields[field]?.toString() ?? 'Belum diketahui'}'),
        ])),
      const Text('Tidak menghitung volume, PR, kesiapan atau progression dari fixture ini. Warm-up/cooldown dilaporkan terpisah.'),
    ]);
  }
}
