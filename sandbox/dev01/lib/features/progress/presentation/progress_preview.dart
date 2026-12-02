import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import '../../../shared/fixtures/preview_fixtures.dart';

class ProgressPreview extends StatelessWidget {
  const ProgressPreview({super.key, this.extra = const []});
  final List<Widget> extra;
  @override
  Widget build(BuildContext context) => PreviewPage(title: 'Progres — preview', children: [
    const PreviewNotice(title: 'Belum ada data aktual', message: 'Nilai berikut hanya contoh visual, bukan pengukuran atau personal record.'),
    const PreviewMetric(label: 'Contoh nilai repetisi', value: PreviewFixtures.sampleReps, unit: 'reps'),
    const PreviewPanel(child: Text('Riwayat, koreksi dan perbandingan slot tersedia dalam memori; PR dan laporan production masih HOLD.')),
    ...extra,
  ]);
}
