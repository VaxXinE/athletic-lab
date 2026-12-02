import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../domain/sample_program.dart';

class SeedSchedule extends StatelessWidget {
  const SeedSchedule({super.key, required this.day, required this.onDay});
  final SampleDay day;
  final ValueChanged<SampleDay> onDay;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Template kandidat',
        message: 'A/B/C adalah ceiling terpisah dari fase; tidak otomatis meningkat. Jumat opsional dan tunduk review recovery.'),
      LabSelection<SampleDay>(label: 'Lihat hari kandidat', selected: day,
        options: {for (final d in SampleDay.values) d: dayLabel(d)}, onSelected: onDay),
      Text('${rowsFor(day).length} gerakan kandidat · ${dayLabel(day)}'),
      const PreviewPanel(child: Text('Selasa: jalan/mobilitas; Kamis: persiapan ringan; Sabtu: voli; Minggu: istirahat. Semua kandidat, bukan jadwal yang diterapkan.')),
    ],
  );
}
class SeedDetails extends StatelessWidget {
  const SeedDetails({super.key, required this.day});
  final SampleDay day;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    Text(dayLabel(day)),
    const Text('Set A/B/C (ceiling) · target · istirahat detik · prioritas'),
    for (final row in rowsFor(day))
      PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(row.movement), Text('Set: ${row.setCeilings} · Target: ${row.target}'),
        Text('Rest: ${row.rest} · ${row.priority}'),
      ])),
    const PreviewNotice(title: 'Belum diterapkan', message: 'Tidak ada auto-start, perubahan fase, reschedule atau pilihan substitusi otomatis.'),
  ]);
}
