import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import '../../../shared/fixtures/preview_fixtures.dart';

class HomePreview extends StatelessWidget {
  const HomePreview({super.key, required this.onViewWorkout, this.extra = const []});
  final List<Widget> extra;
  final VoidCallback onViewWorkout;
  @override
  Widget build(BuildContext context) => PreviewPage(title: 'Hari ini', children: [
    const PreviewNotice(title: 'Data sintetis', message: 'Tidak ada penilaian kesiapan atau sesi nyata pada DEV01.'),
    PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('${PreviewFixtures.week} / ${PreviewFixtures.phase}'),
      Text(PreviewFixtures.session, style: Theme.of(context).textTheme.headlineSmall),
      const Text('Contoh program · belum diterapkan'),
    ])),
    PreviewPrimaryAction(label: 'Lihat preview latihan', onPressed: onViewWorkout),
    const PreviewPanel(child: Text('Program, rekomendasi, voli dan cadangan belum aktif di DEV01.')),
    ...extra,
  ]);
}
