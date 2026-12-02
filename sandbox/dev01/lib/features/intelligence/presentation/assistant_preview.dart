import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../../workout/application/sample_workout.dart';
import '../domain/sample_evidence.dart';
import '../domain/sample_assistant.dart';

class AssistantPreview extends StatefulWidget {
  const AssistantPreview({super.key, required this.history, required this.onReview});
  final ValueChanged<String> onReview;
  final SampleHistory history;
  @override
  State<AssistantPreview> createState() => _AssistantPreviewState();
}
class _AssistantPreviewState extends State<AssistantPreview> {
  String _slot = 'sample-1';
  @override
  Widget build(BuildContext context) {
    final result = assessSample(widget.history, _slot);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Progressive Overload Assistant · HOLD',
        message: 'Deskripsi observasi sintetis saja. Tidak ada usulan beban/reps/set atau izin eskalasi.',
        tone: NoticeTone.warning),
      LabSelection<String>(label: 'Slot contoh', selected: _slot,
        options: {for (final t in expandedSampleTargets) t.id: sampleSlotLabel(t)},
        onSelected: (id) => setState(() => _slot = id)),
      LabMetricCard(label: 'Field lengkap', value: result.complete.toString(), unit: 'sesi contoh',
        contextLabel: 'Bukan eligible exposure', coverage: '${result.evidence.where((e) => e.inRoster).length} sesi ber-roster · ${result.evidence.length} total'),
      if (result.evidence.isEmpty) const LabStateSurface(state: LabState.empty),
      for (final row in result.evidence)
        Text('Sesi contoh ${row.sequence}: ${coverageLabel(row.coverage)}'),
      Text(result.latestPairSameFixtureLoad
        ? 'Dua sesi terakhir memiliki massa fixture sama; comparability production belum terbukti.'
        : 'Pasangan terakhir tidak tersedia atau tidak sama secara struktural.'),
      LabAction(label: 'Ambil snapshot review contoh', primary: false, onPressed: () => widget.onReview(_slot)),
      LabSectionList(title: 'Mengapa HOLD', rows: [
        for (final reason in result.reasons) Text(reason),
      ]),
    ]);
  }
}
