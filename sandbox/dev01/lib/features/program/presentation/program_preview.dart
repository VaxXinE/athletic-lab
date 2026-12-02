import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import '../../../shared/fixtures/preview_fixtures.dart';

class ProgramPreview extends StatelessWidget {
  const ProgramPreview({super.key, this.extra = const []});
  final List<Widget> extra;
  @override
  Widget build(BuildContext context) => PreviewPage(title: 'Program latihan', children: [
    const PreviewNotice(title: 'Contoh jadwal', message: 'Tidak ada prescription, perubahan fase atau rencana tersimpan.'),
    const PreviewPanel(child: Text('${PreviewFixtures.week} · ${PreviewFixtures.phase}')),
    for (final name in PreviewFixtures.exercises) PreviewPanel(child: Text(name)),
    const PreviewPanel(child: Text('Pustaka kandidat dan voli tersedia sebagai fixture; profil gerakan belum direview.')),
    ...extra,
  ]);
}
