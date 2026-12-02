/// Separate review-only rest demonstration. Explicit monotonic milliseconds
/// supplied by caller. No durable timer, system wall clock, cues or auto-start.
enum SampleRestState { idle, running, uncertain, skipped }
class SampleRest {
  SampleRestState _state = SampleRestState.idle;
  int? _start;
  static const int _duration = 90; // Existing DEV02 display fixture, not training policy.
  SampleRestState get state => _state;

  void reset() { _state = SampleRestState.idle; _start = null; }
  bool start(int elapsedMs) {
    if (elapsedMs < 0 || _state == SampleRestState.running) return false;
    _start = elapsedMs;
    _state = SampleRestState.running;
    return true;
  }
  int? remainingAt(int elapsedMs) {
    if (_state != SampleRestState.running || _start == null || elapsedMs < _start!) return null;
    final elapsed = elapsedMs - _start!;
    if (elapsed >= _duration * 1000) return 0;
    return (_duration * 1000 - elapsed + 999) ~/ 1000;
  }
  void interrupt() {
    if (_state == SampleRestState.running) {
      _state = SampleRestState.uncertain;
      _start = null;
    }
  }
  bool skip(int elapsedMs) {
    if (remainingAt(elapsedMs) == null) return false;
    _state = SampleRestState.skipped; _start = null;
    return true;
  }
}
