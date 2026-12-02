import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import '../../../shared/fixtures/preview_fixtures.dart';

class WorkoutPreview extends StatelessWidget {
  const WorkoutPreview({super.key, this.extra = const [], this.sessionLabel = 'Belum ada sesi contoh'});
  final List<Widget> extra;
  final String sessionLabel;
  @override
  Widget build(BuildContext context) => PreviewPage(title: 'Latihan — preview', children: [
    PreviewNotice(title: sessionLabel, tone: NoticeTone.info,
      message: 'Hanya navigasi sesi sintetis. Tidak ada set nyata atau hasil tersimpan.'),
    ...extra,
    const PreviewPanel(child: Text(PreviewFixtures.session)),
    const PreviewMetric(label: 'Contoh previous · Goblet Squat', value: PreviewFixtures.sampleMass, unit: 'kg'),
    const PreviewMetric(label: 'Contoh repetisi previous', value: PreviewFixtures.sampleReps, unit: 'reps'),
    const PreviewPanel(child: Text('Logger dan timer hanya contoh dalam memori. Durable receipt belum tersedia.')),
  ]);
}
