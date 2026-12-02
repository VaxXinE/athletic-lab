import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';

class ProfilePreview extends StatelessWidget {
  const ProfilePreview({super.key});
  @override
  Widget build(BuildContext context) => const PreviewPage(title: 'Profil — preview', children: [
    PreviewNotice(title: 'Tidak ada profil pengguna', message: 'Jangan memasukkan data pribadi. Tema di menu atas hanya disimpan di memori.'),
    PreviewPanel(child: Text('Peralatan dan tujuan — belum aktif')),
    PreviewPanel(child: Text('Cadangan, keamanan dan kelola data — belum aktif')),
    PreviewNotice(title: 'Proteksi production belum tersedia', tone: NoticeTone.warning,
      message: 'Tidak ada autentikasi, enkripsi atau penyimpanan lokal pada scaffold ini.'),
  ]);
}
