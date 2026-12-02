import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import '../../../shared/fixtures/preview_fixtures.dart';

class WorkoutPreview extends StatelessWidget {
  const WorkoutPreview({super.key, this.extra = const []});
  final List<Widget> extra;
  @override
  Widget build(BuildContext context) => PreviewPage(title: 'Latihan — preview', children: [
    const PreviewNotice(title: 'Belum ada sesi aktif', tone: NoticeTone.warning,
      message: 'DEV01 tidak dapat memulai latihan, mencatat set atau menyimpan hasil.'),
    const PreviewPanel(child: Text(PreviewFixtures.session)),
    const PreviewMetric(label: 'Contoh previous · Goblet Squat', value: PreviewFixtures.sampleMass, unit: 'kg'),
    const PreviewMetric(label: 'Contoh repetisi previous', value: PreviewFixtures.sampleReps, unit: 'reps'),
    const PreviewPanel(child: Text('Actual, timer, stop/resume dan receipt mengikuti kontrak tahap berikutnya.')),
    ...extra,
  ]);
}
