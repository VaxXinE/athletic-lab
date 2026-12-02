import 'sample_assistant.dart';

/// Value equality on a local synthetic dependency snapshot, never an auth proof.
typedef ReviewStamp = ({int history, int readiness, int sport, int gear, int profile, int run, String session, int lifecycle});
enum ReviewChoice { acknowledged, declined, deferred }

class SampleReview {
  SampleReview({required this.slotId, required this.stamp, required this.assessment});
  final String slotId;
  final ReviewStamp stamp;
  final SampleAssessment assessment;
  ReviewChoice? _choice;
  ReviewChoice? get choice => _choice;
  bool isStale(ReviewStamp current) => stamp != current;
  bool respond(ReviewStamp current, ReviewChoice value) {
    if (isStale(current) || _choice != null) return false;
    _choice = value;
    return true;
  }
  // No reviewed delta, L2 authority, effect or apply endpoint exists.
  bool get canAcceptChange => false;
  bool get applied => false;
}
