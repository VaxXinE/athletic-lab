import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../domain/sample_readiness.dart';

String regionLabel(SampleRegion r) => switch (r) {
  SampleRegion.shoulder => 'Bahu', SampleRegion.knee => 'Lutut',
  SampleRegion.ankle => 'Pergelangan kaki', SampleRegion.calf => 'Betis',
  SampleRegion.hip => 'Pinggul',
};
class ReadinessPreview extends StatelessWidget {
  const ReadinessPreview({super.key, required this.readiness, required this.held,
    required this.onReport, required this.onHold});
  final SampleReadiness readiness;
  final bool held;
  final void Function(SampleRegion, FatigueReport) onReport;
  final ValueChanged<bool> onHold;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const PreviewNotice(title: 'Readiness fixture · bukan clearance',
        message: 'Pilih skenario sintetis saja. Tidak ada diagnosis, skor atau izin latihan.'),
      LabStateSurface(state: held ? LabState.held : LabState.unknown),
      LabAction(label: held ? 'Hapus hold contoh' : 'Aktifkan hold contoh',
        onPressed: () => onHold(!held), primary: false),
      const Text('Hold adalah skenario reviewer; menghapusnya tidak memberi clearance nyata.'),
      for (final region in SampleRegion.values)
        LabSelection<FatigueReport>(label: 'Fatigue contoh · ${regionLabel(region)}',
          selected: readiness.reportFor(region),
          options: const {FatigueReport.unknown: 'Belum diketahui',
            FatigueReport.reported: 'Dilaporkan', FatigueReport.noneReported: 'Tidak dilaporkan'},
          onSelected: (value) => onReport(region, value)),
    ],
  );
}
