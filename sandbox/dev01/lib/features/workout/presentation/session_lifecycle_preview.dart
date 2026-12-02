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
      LabAction(label:'Konfirmasi akhir sesi terjeda',onPressed:widget.workout.hasDrafts?null:(){
        widget.onFinish();
      },state:widget.workout.hasDrafts?LabActionState.unavailable:LabActionState.ready,
        reason:'Draft masih ada.'),
      LabAction(label:'Batalkan tinjauan akhir sesi',primary:false,onPressed:()=>setState(()=>_review=false)),
    ],
  ]);
}
