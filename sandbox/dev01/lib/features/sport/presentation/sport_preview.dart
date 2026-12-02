import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../domain/sample_sport.dart';

String describeSportFact(SportFact fact, String unit) => fact.value == null
    ? 'Belum diketahui'
    : '${fact.value} $unit · ${fact.provenance == SportProvenance.observed ? 'observed fixture' : 'estimated fixture'}';

class SportSchedulePreview extends StatelessWidget {
  const SportSchedulePreview({super.key});
  @override
  Widget build(BuildContext context) => const LabSectionList(title: 'Jadwal kandidat', rows: [
    Text('Sabtu · voli · waktu mulai belum diketahui'),
    Text('Jumat · sesi ringan opsional sesuai seed; konflik belum dapat dievaluasi'),
    LabStateSurface(state: LabState.unknown),
    Text('Tidak ada countdown pertandingan, clearance atau keputusan penyesuaian otomatis.'),
  ]);
}

class SportLogPreview extends StatelessWidget {
  const SportLogPreview({super.key, required this.sport, required this.onSelect});
  final SampleSport sport;
  final ValueChanged<SportScenario> onSelect;
  @override
  Widget build(BuildContext context) {
    final event = sport.event;
    final numerator = event.loadNumerator;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Satu event contoh', message: 'Pilih fixture, bukan mencatat aktivitas nyata. Tidak ada estimasi kontak dari durasi.'),
      LabSelection<SportScenario>(label: 'Skenario exposure', selected: sport.scenario,
        options: const {SportScenario.unknown: 'Unknown', SportScenario.observed: 'Observed',
          SportScenario.estimated: 'Estimated', SportScenario.zeroContacts: 'Known zero'}, onSelected: onSelect),
      LabSectionList(title: 'Fakta contoh', rows: [
        Text('Durasi: ${describeSportFact(event.duration, 'detik')}'),
        Text('RPE: ${describeSportFact(event.rpe, '/10')}'),
        Text('Kontak: ${describeSportFact(event.contacts, 'kontak')}'),
        Text(numerator == null ? 'Session load AU: belum diketahui' : 'Session load AU: $numerator/60 (rasio eksak)'),
      ]),
      const Text('AU bukan kalori, volume strength atau indikator risiko cedera. Match time dan recovery belum direview.'),
    ]);
  }
}
