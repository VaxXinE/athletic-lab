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
  const SeedDetails({super.key, required this.day, required this.ceiling, required this.onCeiling});
  final SampleDay day;
  final SeedCeiling ceiling;
  final ValueChanged<SeedCeiling> onCeiling;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    Text(dayLabel(day)),
    LabSelection<SeedCeiling>(label: 'Lihat ceiling kandidat (bukan fase aktif)', selected: ceiling,
      options: const {SeedCeiling.a: 'A', SeedCeiling.b: 'B', SeedCeiling.c: 'C'}, onSelected: onCeiling),
    Semantics(liveRegion: true, child: Text('${candidateSlotCount(day, ceiling)} slot maksimum kandidat · ${ceiling.name.toUpperCase()}')),
    const Text('Termasuk core, timed dan carry; bukan total hipertrofi atau jumlah set yang disetujui.'),
    const Text('Set A/B/C (ceiling) · target · istirahat detik · prioritas'),
    for (final entry in candidateRoster(day, ceiling))
      PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(entry.source.movement), Text('Ceiling dipilih: ${entry.slots} · A/B/C: ${entry.source.setCeilings}'),
        Text('Target: ${entry.source.target} · Rest: ${entry.source.rest} detik'),
        Text('Prioritas: ${entry.source.priority}'),
      ])),
    const PreviewNotice(title: 'Belum diterapkan', message: 'Tidak ada auto-start, perubahan fase, reschedule atau pilihan substitusi otomatis. Jumat tetap opsional; seluruh eligibility belum diverifikasi.'),
  ]);
}
