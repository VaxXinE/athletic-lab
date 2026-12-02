import 'sample_evidence.dart';

/// No recommendation delta is generated until reviewed gates are available.
/// The latest adjacent pair is descriptive only; no cherry-picking older pairs.
class SampleAssessment {
  SampleAssessment(List<SlotEvidence> evidence)
      : evidence = List.unmodifiable(evidence);
  final List<SlotEvidence> evidence;
  int get complete => evidence.where((e) => e.coverage == ObservationCoverage.complete).length;
  bool get latestPairSameFixtureLoad {
    if (evidence.length < 2) return false;
    final a = evidence[evidence.length - 2].actual;
    final b = evidence.last.actual;
    return a != null && b != null && sameFixtureLoad(a, b);
  }
  bool get canEscalate => false;
  List<String> get reasons => [
    if (evidence.isEmpty) 'Belum ada sesi contoh berakhir.',
    if (!latestPairSameFixtureLoad) 'Dua sesi terakhir belum membentuk pasangan fixture lengkap dengan massa sama.',
    'Kronologi kalender, exact profile/purpose, equipment, RIR/form dan safety belum direview.',
    'Policy, target epoch, budget dan otorisasi production belum tersedia.',
  ];
}
SampleAssessment assessSample(SampleHistory history, String slotId) =>
    SampleAssessment(slotEvidence(history.sessions, slotId));
