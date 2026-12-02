import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
/// Read-only phase overview from Master PRD v0.8, never a calendar promotion.
class CyclePreview extends StatefulWidget {
  const CyclePreview({super.key});
  @override
  State<CyclePreview> createState()=>_CyclePreviewState();
}
class _CyclePreviewState extends State<CyclePreview>{
  int _week=1;
  String phase(int week)=>week<=2?'Adaptasi':week<=4?'Foundation':week<=8?'Hipertrofi':'Athletic review';
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const PreviewNotice(title:'Tinjauan 12 minggu · kandidat',message:'Pilih minggu untuk membaca template. Tidak mengubah fase aktif, occurrence, ceiling atau target. Tidak ada kenaikan otomatis berdasarkan kalender.'),
    LabSelection<int>(label:'Minggu yang ditinjau',selected:_week,
      options:{for(var i=1;i<=12;i++)i:'$i'},onSelected:(v)=>setState(()=>_week=v)),
    Semantics(liveRegion:true,child:Text('Minggu $_week · ${phase(_week)}')),
    const Text('1–2 adaptasi · 3–4 foundation · 5–8 hipertrofi · 9–12 athletic review.'),
    const Text('Akhir siklus: review untuk repeat, maintain, deload atau program berikutnya. Seluruh perubahan tetap HOLD sampai kontrak dan approval terpenuhi.'),
  ]);
}
