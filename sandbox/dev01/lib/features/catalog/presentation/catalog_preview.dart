import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../domain/sample_catalog.dart';

class CatalogPreview extends StatefulWidget {
  const CatalogPreview({super.key, required this.onGuide});
  final ValueChanged<String> onGuide;
  @override
  State<CatalogPreview> createState() => _CatalogPreviewState();
}
class _CatalogPreviewState extends State<CatalogPreview> {
  String _query = '';
  String? _group;
  @override
  Widget build(BuildContext context) {
    final results = searchCatalog(_query, group: _group);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: '79 kandidat · review pending',
        message: 'Filter metadata, bukan rekomendasi atau verifikasi kelayakan peralatan.'),
      TextField(key: const PageStorageKey('catalog-search'),
        decoration: const InputDecoration(labelText: 'Cari nama atau peralatan contoh'),
        onChanged: (value) => setState(() => _query = value)),
      LabSelection<String>(label: 'Kelompok', selected: _group ?? '',
        options: {'': 'Semua', for (final e in sampleCatalog) e.group: e.group},
        onSelected: (v) => setState(() => _group = v.isEmpty ? null : v)),
      Semantics(liveRegion: true, child: Text('${results.length} kandidat')),
      if (results.isEmpty) const LabStateSurface(state: LabState.empty),
      for (final entry in results)
        PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(entry.name), Text(entry.gear),
          Text(entry.skill == 'G' ? 'Gated · tidak eligible' : 'Review pending'),
          LabAction(label: 'Lihat metadata ${entry.name}', primary: false,
            onPressed: () => widget.onGuide(entry.id)),
        ])),
    ]);
  }
}

class CandidateGuide extends StatelessWidget {
  const CandidateGuide({super.key, required this.id});
  final String? id;
  @override
  Widget build(BuildContext context) {
    final e = catalogById(id);
    return PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(e?.name ?? 'Belum ada variant yang dipilih'),
      if (e != null) ...[Text('Peralatan kandidat: ${e.gear}'), Text('Kelompok: ${e.group}'), Text('Skill metadata: ${e.skill}')],
      const PreviewNotice(title: 'Panduan belum diaktifkan',
        message: 'Review exact variant, teknik, media dan hak konten belum selesai. Tidak ada instruksi gerakan atau prescription.'),
    ]));
  }
}

class EquipmentPreview extends StatelessWidget {
  const EquipmentPreview({super.key});
  @override
  Widget build(BuildContext context) => const LabSectionList(title: 'Inventaris kandidat', rows: [
    Text('Dumbbell pair — konfigurasi dan massa belum diketahui'),
    Text('Kettlebell — massa dan rating belum diketahui'),
    Text('Push-up board — rating belum diketahui'),
    Text('Bodyweight — konteks gerakan belum direview'),
    LabStateSurface(state: LabState.unknown),
    Text('Tidak ada solver atau clearance; konfigurasi fixture satu handle di bawah tidak mengubah inventaris nyata. Tidak mengasumsikan bench/pull-up bar.'),
  ]);
}
