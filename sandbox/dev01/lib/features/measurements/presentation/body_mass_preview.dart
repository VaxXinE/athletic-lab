import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../domain/sample_body_mass.dart';

class BodyMassPreview extends StatefulWidget {
  const BodyMassPreview({super.key,required this.mass,required this.onPrepare,
    required this.onEdit,required this.onCapture,required this.onCancel});
  final SampleBodyMass mass;
  final bool Function() onPrepare,onCapture,onCancel;
  final bool Function(String) onEdit;
  @override
  State<BodyMassPreview> createState()=>_BodyMassPreviewState();
}
class _BodyMassPreviewState extends State<BodyMassPreview> {
  final _controller=TextEditingController();
  final _focus=FocusNode();
  String? _message;
  @override
  void initState(){super.initState();_controller.text=widget.mass.draft;}
  @override
  void dispose(){_controller.dispose();_focus.dispose();super.dispose();}
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const PreviewNotice(title:'Massa tubuh opsional · fixture',message:'Gunakan angka contoh, bukan data pribadi. Bilangan bulat positif dalam gram. Tidak ada BMI, target berat, penilaian kesehatan, tes maksimum atau perubahan program.'),
    if(!widget.mass.pending)
      LabAction(label:'Siapkan observasi massa contoh',onPressed:(){
        if(widget.onPrepare()&&mounted)setState((){_controller.clear();_message=null;});
      })
    else ...[
      LabInput(label:'Massa tubuh contoh',unit:'g',controller:_controller,focusNode:_focus,
        keyboardType:TextInputType.number,onChanged:(v){
          final ok=widget.onEdit(v);
          if(!ok)_controller.text=widget.mass.draft;
          setState(()=>_message=ok?null:'Input tidak diterima.');
        }),
      LabAction(label:'Catat massa contoh dalam memori',onPressed:(){
        final ok=widget.onCapture();
        if(!mounted)return;
        setState((){_message=ok?'Observasi contoh dicatat dalam memori.':'Isi gram positif yang valid; tidak ada catatan baru.';if(ok)_controller.clear();});
        if(!ok)_focus.requestFocus();
      }),
      LabAction(label:'Batalkan draft massa contoh',primary:false,onPressed:(){
        if(widget.onCancel()&&mounted)setState((){_controller.clear();_message=null;});
      }),
    ],
    if(_message!=null)Semantics(liveRegion:true,child:Text(_message!)),
    if(widget.mass.entries.isEmpty)const LabStateSurface(state:LabState.empty),
    LabSectionList(title:'Urutan observasi sintetis (bukan tanggal)',rows:[
      for(final e in widget.mass.entries.reversed)Text('Observasi ${e.sequence}: ${e.grams} g'),
    ]),
    if(widget.mass.latestDeltaGrams!=null)
      Text('Selisih dua observasi terakhir: ${widget.mass.latestDeltaGrams} g (bukan tren waktu, target atau evaluasi kesehatan).'),
    const Text('Jump trend tetap HOLD sampai profil dan metode pengukuran direview.'),
  ]);
}
