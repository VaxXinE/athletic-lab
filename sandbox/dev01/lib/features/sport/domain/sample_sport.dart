/// One reviewer fixture event. No inferred contact count or match window.
enum SportProvenance { observed, estimated, unknown }
enum SportScenario { unknown, observed, estimated, zeroContacts }
class SportFact {
  const SportFact(this.value, this.provenance)
      : assert((value == null) == (provenance == SportProvenance.unknown)),
        assert(value == null || value >= 0);
  final int? value;
  final SportProvenance provenance;
}
const unknownSportFact = SportFact(null, SportProvenance.unknown);
class SampleSportEvent {
  const SampleSportEvent(this.duration, this.rpe, this.contacts);
  final SportFact duration, rpe, contacts;
  /// MET23 exact AU numerator, denominator 60; only observed operands.
  BigInt? get loadNumerator {
    if (duration.provenance != SportProvenance.observed ||
        rpe.provenance != SportProvenance.observed) return null;
    final seconds = duration.value;
    final effort = rpe.value;
    if (seconds == null || seconds < 0 || effort == null || effort < 0 || effort > 10) return null;
    return BigInt.from(seconds) * BigInt.from(effort);
  }
}
const sportFixtures = <SportScenario, SampleSportEvent>{
  SportScenario.unknown: SampleSportEvent(unknownSportFact, unknownSportFact, unknownSportFact),
  SportScenario.observed: SampleSportEvent(
    SportFact(3600, SportProvenance.observed), SportFact(5, SportProvenance.observed),
    SportFact(12, SportProvenance.observed)),
  SportScenario.estimated: SampleSportEvent(
    SportFact(3600, SportProvenance.estimated), unknownSportFact,
    SportFact(12, SportProvenance.estimated)),
  SportScenario.zeroContacts: SampleSportEvent(
    SportFact(1800, SportProvenance.observed), SportFact(0, SportProvenance.observed),
    SportFact(0, SportProvenance.observed)),
};

class SampleSport {
  SportScenario _scenario = SportScenario.unknown;
  int _revision = 0;
  SportScenario get scenario => _scenario;
  int get revision => _revision;
  SampleSportEvent get event => sportFixtures[_scenario]!;
  void select(SportScenario value) {
    if (_scenario == value) return;
    _scenario = value; _revision++;
  }
  void clear() { _scenario = SportScenario.unknown; _revision++; }
}
