import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import '../../../shared/fixtures/preview_fixtures.dart';

class WorkoutPreview extends StatelessWidget {
  const WorkoutPreview({super.key});
  @override
  Widget build(BuildContext context) => const PreviewPage(title: 'Latihan — preview', children: [
    PreviewNotice(title: 'Belum ada sesi aktif', tone: NoticeTone.warning,
      message: 'DEV01 tidak dapat memulai latihan, mencatat set atau menyimpan hasil.'),
    PreviewPanel(child: Text(PreviewFixtures.session)),
    PreviewMetric(label: 'Contoh previous · Goblet Squat', value: PreviewFixtures.sampleMass, unit: 'kg'),
    PreviewMetric(label: 'Contoh repetisi previous', value: PreviewFixtures.sampleReps, unit: 'reps'),
    PreviewPanel(child: Text('Actual, timer, stop/resume dan receipt mengikuti kontrak tahap berikutnya.')),
  ]);
}
