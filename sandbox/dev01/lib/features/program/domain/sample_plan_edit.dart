import 'sample_program.dart';

enum PlanDraftResponse { declined, deferred }
/// Future-only reduction proposal against a candidate ceiling; never applied.
class SamplePlanEdit {
  SamplePlanEdit(this.day, this.ceiling, this.row, this.after, this.contextRevision);
  final SampleDay day;
  final SeedCeiling ceiling;
  final CandidateRosterRow row;
  final int after, contextRevision;
  PlanDraftResponse? _response;
  PlanDraftResponse? get response => _response;
  bool get applied => false;
  bool get canApply => false;
  bool stale(int current) => current != contextRevision;
  bool respond(PlanDraftResponse value, int current) {
    if (stale(current) || _response != null) return false;
    _response = value; return true;
  }
  static SamplePlanEdit? propose(SampleDay day, SeedCeiling ceiling, String id, int after, int revision) {
    for (final row in candidateRoster(day, ceiling)) {
      if (row.id == id && row.source.priority.startsWith('optional') &&
          after >= 0 && after < row.slots) {
        return SamplePlanEdit(day, ceiling, row, after, revision);
      }
    }
    return null;
  }
}
