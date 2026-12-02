import 'package:flutter/material.dart';
import '../../../core/design/preview_components.dart';
import 'component_gallery.dart';

class ProfilePreview extends StatelessWidget {
  const ProfilePreview({super.key, this.extra = const [], this.allowGallery = true});
  final List<Widget> extra;
  final bool allowGallery;
  @override
  Widget build(BuildContext context) => PreviewPage(title: 'Profil — preview', children: [
    const PreviewNotice(title: 'Profil fixture dalam memori', message: 'Jangan memasukkan data pribadi. Preferensi contoh dan tema tidak disimpan secara durable.'),
    const PreviewPanel(child: Text('Peralatan — fixture tersedia; tujuan dan prioritas belum diterapkan')),
    const PreviewPanel(child: Text('Cadangan, keamanan dan kelola data — belum aktif')),
    const PreviewNotice(title: 'Proteksi production belum tersedia', tone: NoticeTone.warning,
      message: 'Tidak ada autentikasi, enkripsi atau penyimpanan lokal pada scaffold ini.'),
    if (allowGallery) PreviewPrimaryAction(label: 'Buka component gallery', onPressed: () {
      Navigator.of(context).push<void>(MaterialPageRoute<void>(builder: (_) => const ComponentGallery()));
    }),
    ...extra,
  ]);
}
