import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../domain/sample_profile.dart';
class ProfileFactsPreview extends StatelessWidget {
  const ProfileFactsPreview({super.key,required this.profile,required this.onMinutes,
    required this.onInterest,required this.editable});
  final SampleProfile profile;
  final ValueChanged<int?> onMinutes;
  final ValueChanged<FixtureGoal?> onInterest;
  final bool editable;
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    const PreviewNotice(title:'Profil contoh · preferensi belum diterapkan',
      message:'Hanya pilihan sintetis. Jangan masukkan data pribadi. Safety dan recovery tetap prioritas; tidak ada perubahan program atau clearance.'),
    if(editable) ...[
      LabSelection<int>(label:'Waktu tersedia (contoh, bukan rekomendasi)',selected:profile.minutes??-1,
        options:{-1:'Unknown',for(final v in SampleProfile.timeChoices) v:'$v menit'},
        onSelected:(v)=>onMinutes(v==-1?null:v)),
      LabSelection<String>(label:'Minat untuk tinjauan tujuan (bukan prioritas terapan)',
        selected:profile.interest?.name??'unknown',
        options:{'unknown':'Belum memilih',for(final goal in FixtureGoal.values) goal.name:fixtureGoalLabel(goal)},
        onSelected:(v)=>onInterest(v=='unknown'?null:FixtureGoal.values.byName(v))),
    ] else ...[
      Text('Waktu contoh: ${profile.minutes==null?'Unknown':'${profile.minutes} menit'}'),
      Text('Minat: ${profile.interest==null?'Belum memilih':fixtureGoalLabel(profile.interest!)}'),
      const Text('Ubah preferensi setelah sesi selesai.'),
    ],
    const Text('Batasan dan kelelahan ditinjau di Kesiapan & batasan. Pilihan minat tidak memberi tambahan dosis atau target otot.'),
  ]);
}
