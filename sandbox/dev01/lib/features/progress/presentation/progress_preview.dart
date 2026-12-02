import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import '../../../shared/fixtures/preview_fixtures.dart';

class ProgressPreview extends StatelessWidget {
  const ProgressPreview({super.key});
  @override
  Widget build(BuildContext context) => const PreviewPage(title: 'Progres — preview', children: [
    PreviewNotice(title: 'Belum ada data aktual', message: 'Nilai berikut hanya contoh visual, bukan pengukuran atau personal record.'),
    PreviewMetric(label: 'Contoh nilai repetisi', value: PreviewFixtures.sampleReps, unit: 'reps'),
    PreviewPanel(child: Text('Riwayat, koreksi, PR dan laporan sebanding belum aktif.')),
  ]);
}
