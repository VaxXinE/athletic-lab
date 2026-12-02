import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../application/sample_workout.dart';
import '../domain/sample_session_notes.dart';

class SessionNotesPreview extends StatelessWidget {
  const SessionNotesPreview({super.key, required this.notes, required this.onReport});
  final SessionNotes notes;
  final void Function(SessionPart,PartReport) onReport;
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const PreviewNotice(title:'Warm-up & cooldown · laporan contoh',
      message:'Bukan instruksi gerakan, durasi, atau clearance. Tidak dihitung sebagai work set. Status tidak memulai latihan otomatis.'),
    for(final part in SessionPart.values)
      LabSelection<PartReport>(label:partLabel(part),
        selected:part==SessionPart.warmup?notes.warmup:notes.cooldown,
        options:{for(final report in PartReport.values) report:partReportLabel(report)},
        onSelected:(v)=>onReport(part,v)),
  ]);
}
class SessionNotesSummary extends StatelessWidget {
  const SessionNotesSummary({super.key,required this.notes});
  final SessionNotes notes;
  @override
  Widget build(BuildContext context)=>LabSectionList(title:'Laporan terpisah dari set',rows:[
    Text('Warm-up: ${partReportLabel(notes.warmup)}'),
    Text('Cooldown: ${partReportLabel(notes.cooldown)}'),
  ]);
}
/// Explicit synthetic finish result; never claims a durable save.
class FixtureFinishAction extends StatefulWidget {
  const FixtureFinishAction({super.key,required this.label,required this.hasDrafts,required this.onFinish});
  final String label;
  final bool hasDrafts;
  final bool Function() onFinish;
  @override
  State<FixtureFinishAction> createState()=>_FixtureFinishActionState();
}
class _FixtureFinishActionState extends State<FixtureFinishAction> {
  bool _rejected=false;
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    LabAction(label:widget.label,onPressed:widget.hasDrafts?null:(){
      final ok=widget.onFinish();
      if(mounted)setState(()=>_rejected=!ok);
    },state:widget.hasDrafts?LabActionState.unavailable:LabActionState.ready,
      reason:widget.hasDrafts?'Draft masih ada.':null),
    if(_rejected)Semantics(liveRegion:true,child:const Text('Akhir sesi tidak terkonfirmasi. Sesi dan catatan contoh tidak dihapus. Tinjau konteks sebelum mencoba lagi.')),
  ]);
}

class PausedFinishPreview extends StatefulWidget {
  const PausedFinishPreview({super.key,required this.workout,required this.onDiscard,
    required this.onFinish});
  final SampleWorkout workout;
  final bool Function(String) onDiscard;
  final bool Function() onFinish;
  @override
  State<PausedFinishPreview> createState()=>_PausedFinishPreviewState();
}
class _PausedFinishPreviewState extends State<PausedFinishPreview>{
  bool _review=false;
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const PreviewNotice(title:'Akhiri tanpa melanjutkan latihan',message:'Sesi terjeda dapat diakhiri secara parsial. Actual yang telah dicatat tetap ada; slot kosong tidak diubah menjadi nol.'),
    if(!_review) LabAction(label:'Tinjau akhir sesi terjeda',primary:false,onPressed:()=>setState(()=>_review=true))
    else ...[
      for(final t in widget.workout.targets)
        Text('${sampleSlotLabel(t)}: ${widget.workout.actuals[t.id]?.outcome.name??'pending'}'),
      for(final t in widget.workout.targets.where((t)=>widget.workout.hasDraftFor(t.id)))
        LabAction(label:'Buang draft ${sampleSlotLabel(t)}',primary:false,onPressed:(){
          if(widget.onDiscard(t.id)&&mounted)setState((){});
        }),
      if(widget.workout.hasDrafts) const Text('Draft belum diputuskan. Buang setiap draft secara eksplisit atau batalkan tinjauan.'),
      FixtureFinishAction(label:'Konfirmasi akhir sesi terjeda',hasDrafts:widget.workout.hasDrafts,onFinish:widget.onFinish),
      LabAction(label:'Batalkan tinjauan akhir sesi',primary:false,onPressed:()=>setState(()=>_review=false)),
    ],
  ]);
}
