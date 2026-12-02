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

class SportLogPreview extends StatefulWidget {
  const SportLogPreview({super.key, required this.sport, required this.onSelect, required this.onPrepare, required this.onCapture, required this.onCancel});
  final SampleSport sport;
  final ValueChanged<SportScenario> onSelect;
  final VoidCallback onPrepare, onCapture, onCancel;
  @override
  State<SportLogPreview> createState()=>_SportLogPreviewState();
}
class _SportLogPreviewState extends State<SportLogPreview>{
  String _filter='all';
  @override
  Widget build(BuildContext context) {
    final sport=widget.sport;
    final visible=filterSportByDuration(sport.entries,_filter=='all'?null:SportProvenance.values.byName(_filter));
    final event = sport.event;
    final numerator = event.loadNumerator;
    final totals = sport.totals;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Event olahraga contoh', message: 'Pilih fixture untuk review; mulai event baru secara eksplisit sebelum mencatatnya. Tidak ada estimasi kontak dari durasi.'),
      LabSelection<SportScenario>(label: 'Skenario exposure', selected: sport.scenario,
        options: const {SportScenario.unknown: 'Unknown', SportScenario.observed: 'Observed',
          SportScenario.estimated: 'Estimated', SportScenario.zeroContacts: 'Known zero'}, onSelected: widget.onSelect),
      LabSectionList(title: 'Fakta contoh', rows: [
        Text('Durasi: ${describeSportFact(event.duration, 'detik')}'),
        Text('RPE: ${describeSportFact(event.rpe, '/10')}'),
        Text('Kontak: ${describeSportFact(event.contacts, 'kontak')}'),
        Text(numerator == null ? 'Session load AU: belum diketahui' : 'Session load AU: $numerator/60 (rasio eksak)'),
      ]),
      if (!sport.pending) LabAction(label:'Siapkan event contoh baru',onPressed:widget.onPrepare)
      else ...[
        LabAction(label:'Catat event contoh dalam memori',onPressed:widget.onCapture),
        LabAction(label:'Batalkan event contoh',primary:false,onPressed:widget.onCancel),
      ],
      LabSectionList(title:'Subtotal riwayat olahraga (fixture)',rows:[
        Text('Event tercatat: ${totals.count}'),
        Text('Durasi observed: ${totals.observedSeconds ?? 'Tidak tersedia'} detik'),
        Text('Durasi estimated: ${totals.estimatedSeconds ?? 'Tidak tersedia'} detik'),
        Text('Durasi unknown: ${totals.unknownDuration} event'),
        Text('Kontak observed: ${totals.observedContacts ?? 'Tidak tersedia'}'),
        Text('Kontak estimated: ${totals.estimatedContacts ?? 'Tidak tersedia'}'),
        Text('Kontak unknown: ${totals.unknownContacts} event'),
        Text('AU known subtotal: ${totals.auNumerator==null?'Tidak tersedia':'${totals.auNumerator}/60'} · ${totals.auKnown}/${totals.count} event'),
      ]),
      LabSelection<String>(label:'Filter provenance durasi (daftar saja)',selected:_filter,
        options:const {'all':'Semua event','observed':'Durasi observed','estimated':'Durasi estimated','unknown':'Durasi unknown'},
        onSelected:(v)=>setState(()=>_filter=v)),
      Text('${visible.length}/${sport.entries.length} event ditampilkan; subtotal di atas tetap semua event.'),
      if(visible.isEmpty) const LabStateSurface(state:LabState.empty),
      for(final entry in visible.reversed)
        PreviewPanel(child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
          Text('Event contoh ${entry.sequence}'),
          Text('Durasi: ${describeSportFact(entry.event.duration,'detik')}'),
          Text('RPE: ${describeSportFact(entry.event.rpe,'/10')}'),
          Text('Kontak: ${describeSportFact(entry.event.contacts,'kontak')}'),
        ])),
      const Text('AU bukan kalori, volume strength atau indikator risiko cedera. Match time dan recovery belum direview.'),
    ]);
  }
}
