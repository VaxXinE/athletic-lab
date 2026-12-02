import 'package:flutter/material.dart';
import '../../../core/design/lab_components.dart';
import '../../workout/application/sample_workout.dart';
import '../domain/sample_review.dart';

class ReviewPreview extends StatelessWidget {
  const ReviewPreview({super.key, required this.review, required this.stamp, required this.onChoice});
  final SampleReview? review;
  final ReviewStamp stamp;
  final ValueChanged<ReviewChoice> onChoice;
  @override
  Widget build(BuildContext context) {
    final snapshot = review;
    if (snapshot == null) return const PreviewNotice(title: 'Belum ada snapshot review',
      message: 'Pilih slot dan ambil snapshot. Tidak ada delta program yang bisa disetujui.');
    final stale = snapshot.isStale(stamp);
    final available = !stale && snapshot.choice == null;
    final target = expandedSampleTargets.firstWhere((t) => t.id == snapshot.slotId);
    return PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text('Review contoh · ${sampleSlotLabel(target)}'),
      Text('Snapshot: ${snapshot.assessment.complete}/${snapshot.assessment.evidence.where((e) => e.inRoster).length} sesi ber-roster field lengkap'),
      for (final reason in snapshot.assessment.reasons) Text(reason),
      if (stale) const LabStateSurface(state: LabState.stale),
      Text(switch (snapshot.choice) {
        ReviewChoice.acknowledged => 'HOLD telah ditinjau (bukan approval perubahan)',
        ReviewChoice.declined => 'Review contoh ditolak',
        ReviewChoice.deferred => 'Review contoh ditunda',
        null => 'Belum ada respons review',
      }),
      const Text('Delta: tidak tersedia · Applied: tidak ada'),
      const LabAction(label: 'Setujui perubahan program', state: LabActionState.unavailable,
        onPressed: null, reason: 'Tidak ada delta yang sah atau otorisasi production.'),
      for (final entry in const {
        ReviewChoice.acknowledged: 'Tandai HOLD telah ditinjau',
        ReviewChoice.declined: 'Tolak review contoh',
        ReviewChoice.deferred: 'Tunda review contoh',
      }.entries)
        LabAction(label: entry.value, primary: false,
          state: available ? LabActionState.ready : LabActionState.unavailable,
          reason: available ? null : 'Ambil snapshot baru untuk review ulang.',
          onPressed: available ? () => onChoice(entry.key) : null),
    ]));
  }
}
