/// Reviewer fixture events. No inferred contact count or match window.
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

class SportHistoryEntry {
  const SportHistoryEntry(this.sequence, this.event);
  final int sequence;
  final SampleSportEvent event;
}
/// Known-only subtotal; unknown never becomes zero.
class SportHistoryTotals {
  SportHistoryTotals(List<SportHistoryEntry> entries)
      : count = entries.length,
        observedSeconds = _sum(entries.map((e) => e.event.duration), SportProvenance.observed),
        estimatedSeconds = _sum(entries.map((e) => e.event.duration), SportProvenance.estimated),
        unknownDuration = entries.where((e) => e.event.duration.value == null).length,
        observedContacts = _sum(entries.map((e) => e.event.contacts), SportProvenance.observed),
        estimatedContacts = _sum(entries.map((e) => e.event.contacts), SportProvenance.estimated),
        unknownContacts = entries.where((e) => e.event.contacts.value == null).length,
        auNumerator = _sumKnown(entries.map((e) => e.event.loadNumerator)),
        auKnown = entries.where((e) => e.event.loadNumerator != null).length;
  final int count, unknownDuration, unknownContacts, auKnown;
  final BigInt? observedSeconds, estimatedSeconds, observedContacts, estimatedContacts, auNumerator;
  static BigInt? _sumKnown(Iterable<BigInt?> values) {
    BigInt? total;
    for (final v in values) {
      if (v != null) total = (total ?? BigInt.zero) + v;
    }
    return total;
  }
  static BigInt? _sum(Iterable<SportFact> facts, SportProvenance provenance) =>
    _sumKnown(facts.where((f) => f.provenance == provenance && f.value != null)
      .map((f) => BigInt.from(f.value!)));
}

class SampleSport {
  SportScenario _scenario = SportScenario.unknown;
  int _revision = 0;
  final _entries = <SportHistoryEntry>[];
  bool _pending = false;
  List<SportHistoryEntry> get entries => List.unmodifiable(_entries);
  bool get pending => _pending;
  SportHistoryTotals get totals => SportHistoryTotals(entries);
  // Explicitly prepare a distinct fixture occurrence, even for identical facts.
  bool prepare() {
    if (_pending) return false;
    _pending = true; _scenario = SportScenario.unknown; _revision++; return true;
  }
  bool capture() {
    if (!_pending) return false;
    _entries.add(SportHistoryEntry(_entries.length + 1, event));
    _pending = false; _revision++; return true;
  }
  bool cancel() {
    if (!_pending) return false;
    _pending = false; _scenario = SportScenario.unknown; _revision++; return true;
  }
  SportScenario get scenario => _scenario;
  int get revision => _revision;
  SampleSportEvent get event => sportFixtures[_scenario]!;
  void select(SportScenario value) {
    if (_scenario == value) return;
    _scenario = value; _revision++;
  }
  void clear() { _entries.clear(); _pending = false; _scenario = SportScenario.unknown; _revision++; }
}

List<SportHistoryEntry> filterSportByDuration(List<SportHistoryEntry> entries,SportProvenance? provenance) =>
    List.unmodifiable(entries.where((e)=>provenance==null||e.event.duration.provenance==provenance));
