import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../../workout/application/sample_workout.dart';
import '../../workout/domain/training_values.dart';
import '../domain/sample_equipment.dart';

class EquipmentFixturePreview extends StatelessWidget {
  const EquipmentFixturePreview({super.key,required this.gear,required this.onMass,
    required this.onPairs,required this.onBasis,required this.editable,this.onPlateCount});
  final SampleEquipment gear;
  final void Function(FixtureGearFact,int?) onMass;
  final ValueChanged<int?> onPairs;
  final ValueChanged<int?>? onPlateCount;
  final ValueChanged<FixtureRatingBasis> onBasis;
  final bool editable;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const PreviewNotice(title:'Konfigurasi satu handle contoh',message:'Nilai fixture, bukan peralatan nyata. Dua collar dan pasangan plate simetris hanya untuk aritmetika; dimensi, inventory bersama, rating dan kondisi belum diverifikasi.'),
    if(!editable) const Text('Jeda/akhiri sesi sesuai alur; konfigurasi hanya dapat diedit saat tidak ada sesi aktif atau terjeda.'),
    for(final fact in FixtureGearFact.values) ...[
      Text(switch(fact){FixtureGearFact.handle=>'Handle (g)',FixtureGearFact.collar=>'Satu collar (g)',FixtureGearFact.plate=>'Satu plate (g)'}),
      if(editable) LabSelection<int>(label:'Massa fixture ${fact.name}',selected:gear.mass(fact)??-1,
        options:{-1:'Unknown',for(final v in SampleEquipment.choices[fact]!) v:'$v g'},
        onSelected:(v)=>onMass(fact,v==-1?null:v))
      else Text(gear.mass(fact)?.toString()??'Unknown'),
    ],
    if(editable) ...[
      LabSelection<int>(label:'Jumlah pasangan plate',selected:gear.pairs??-1,
        options:const {-1:'Unknown',0:'0',1:'1',2:'2'},onSelected:(v)=>onPairs(v==-1?null:v)),
      LabSelection<FixtureRatingBasis>(label:'Basis rating (belum terverifikasi)',selected:gear.basis,
        options:const {FixtureRatingBasis.unknown:'Unknown',FixtureRatingBasis.totalMass:'Massa total',FixtureRatingBasis.addedMass:'Massa tambahan'},onSelected:onBasis),
    ] else Text('Pasangan: ${gear.pairs??'Unknown'} · Basis: ${gear.basis.name}'),
    if(editable&&onPlateCount!=null)
      LabSelection<int>(label:'Jumlah plate dalam satu lot contoh',selected:gear.plateCount??-1,
        options:const {-1:'Unknown',0:'0',2:'2',4:'4',8:'8'},onSelected:(v)=>onPlateCount!(v==-1?null:v)),
    if(!editable) Text('Plate dalam lot: ${gear.plateCount??'Unknown'}'),
    for(final two in [false,true])
      Text('${two?'Dua handle simultan':'Satu handle'} · jumlah plate: ${switch(gear.platesEnough(twoHandles:two)){true=>'Cukup secara hitungan',false=>'Tidak cukup',null=>'Unknown'}}'),
    Semantics(liveRegion:true,child:Text('Massa rakitan contoh: ${gear.assembledGrams==null?'Unknown':'${gear.assembledGrams} g'}')),
    const PreviewNotice(title:'Kelayakan tetap HOLD',message:'Rating numerik, kapasitas sleeve, kompatibilitas, kondisi dan alokasi plate antar-handle belum tersedia. Tidak ada solver atau kenaikan beban otomatis.',tone:NoticeTone.warning),
    LabSectionList(title:'Execution mode registry · specimen',rows:[
      for(final mode in ExecutionMode.values)
        Text('${mode.name}: ${fieldsByMode[mode]!.map(fieldLabel).join(', ')}'),
      const Text('Sided bodyweight, sided timed, per-hand carry, jump dan purpose-specific profiles masih menunggu exact registry; tidak dipetakan otomatis.'),
    ]),
  ]);
}
