import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../domain/sample_program.dart';
import '../domain/sample_plan_edit.dart';

class PlanEditPreview extends StatefulWidget {
  const PlanEditPreview({super.key, required this.day, required this.ceiling, required this.draft,
    required this.revision, required this.onPropose, required this.onRespond});
  final SampleDay day;
  final SeedCeiling ceiling;
  final SamplePlanEdit? draft;
  final int revision;
  final bool Function(String,int) onPropose;
  final ValueChanged<PlanDraftResponse> onRespond;
  @override
  State<PlanEditPreview> createState() => _PlanEditPreviewState();
}
class _PlanEditPreviewState extends State<PlanEditPreview> {
  String? _row;
  int? _after;
  String? _message;
  @override
  Widget build(BuildContext context) {
    final rows = candidateRoster(widget.day, widget.ceiling)
      .where((r) => r.source.priority.startsWith('optional')).toList();
    CandidateRosterRow? match;
    for (final r in rows) { if (r.id == _row) match = r; }
    final selected = match;
    final draft = widget.draft;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      PreviewNotice(title: 'Usulan program masa depan · HOLD',
        message: '${dayLabel(widget.day)} · ceiling ${widget.ceiling.name.toUpperCase()}. Hanya simulasi pengurangan slot opsional. Tidak mengubah sesi aktif atau riwayat.'),
      if (rows.isEmpty) const Text('Tidak ada baris opsional pada pilihan ini.'),
      if (rows.isNotEmpty) LabSelection<String>(label: 'Baris opsional', selected: selected?.id,
        options: {for(final r in rows) r.id:r.source.movement},
        onSelected: (id)=>setState((){_row=id;_after=null;_message=null;})),
      if (selected != null) ...[
        LabSelection<int>(label:'Ceiling usulan', selected:_after != null && _after! < selected.slots ? _after : null,
          options:{for(var i=0;i<selected.slots;i++) i:'$i slot'},
          onSelected:(v)=>setState((){_after=v;_message=null;})),
        LabAction(label:'Tinjau perubahan contoh', onPressed:_after==null||_after!>=selected.slots?null:(){
            final ok=widget.onPropose(selected.id,_after!);
            if(mounted)setState(()=>_message=ok?'Usulan contoh tersedia untuk review.':'Usulan ditolak; konteks atau pilihan tidak mengizinkan perubahan.');
          },
          state:_after==null||_after!>=selected.slots?LabActionState.unavailable:LabActionState.ready,
          reason:'Pilih jumlah slot usulan terlebih dahulu.'),
      ],
      if (_message != null) Semantics(liveRegion:true,child:Text(_message!)),
      if (draft != null) ...[
        PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children:[
          Text('${dayLabel(draft.day)} · ${draft.row.source.movement}'),
          Text('Sebelum: ${draft.row.slots} · Usulan: ${draft.after} slot'),
          Text('Target dan rest tidak diubah.'),
          if(draft.stale(widget.revision)) const LabStateSurface(state:LabState.stale),
          Text('Respons: ${draft.response?.name ?? 'Belum ada'} · Applied: tidak ada'),
          for(final v in PlanDraftResponse.values)
            LabAction(label:v==PlanDraftResponse.declined?'Tolak usulan':'Tunda usulan',primary:false,
              onPressed:draft.response==null&&!draft.stale(widget.revision)?()=>widget.onRespond(v):null,
              state:draft.response==null&&!draft.stale(widget.revision)?LabActionState.ready:LabActionState.unavailable,
              reason:'Ambil usulan baru untuk meninjau ulang.'),
        ])),
      ],
      const LabAction(label:'Terapkan perubahan program',state:LabActionState.unavailable,onPressed:null,
        reason:'Reviewed policy, occurrence, budget, dan approval L2 belum tersedia.'),
    ]);
  }
}
