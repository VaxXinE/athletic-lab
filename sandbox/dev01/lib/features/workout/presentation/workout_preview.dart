import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';

class WorkoutPreview extends StatelessWidget {
  const WorkoutPreview({super.key, this.extra = const [], this.sessionLabel = 'Belum ada sesi contoh'});
  final List<Widget> extra;
  final String sessionLabel;
  @override
  Widget build(BuildContext context) => PreviewPage(title: 'Latihan — preview', children: [
    PreviewNotice(title: sessionLabel, tone: NoticeTone.info,
      message: 'Hanya navigasi sesi sintetis. Tidak ada set nyata atau hasil tersimpan.'),
    ...extra,
    const PreviewPanel(child: Text('Previous sebanding belum tersedia; lihat riwayat contoh melalui Progres.')),
    const PreviewPanel(child: Text('Logger dan timer hanya contoh dalam memori. Durable receipt belum tersedia.')),
  ]);
}
