/// Self-reported fixture observations, not performed exercise facts or clearance.
enum SessionPart { warmup, cooldown }
enum PartReport { unknown, reportedDone, skipped }
String partLabel(SessionPart p) => p == SessionPart.warmup ? 'Warm-up' : 'Cooldown';
String partReportLabel(PartReport r) => switch(r) {
  PartReport.unknown => 'Belum diketahui',
  PartReport.reportedDone => 'Dilaporkan selesai (contoh)',
  PartReport.skipped => 'Dilewati (contoh)',
};
typedef SessionNotes = ({PartReport warmup, PartReport cooldown});
const emptySessionNotes = (warmup: PartReport.unknown, cooldown: PartReport.unknown);
class SampleSessionNotes {
  SessionNotes _value = emptySessionNotes;
  SessionNotes get value => _value;
  bool setReport(SessionPart part, PartReport report) {
    final next = part == SessionPart.warmup
      ? (warmup:report,cooldown:_value.cooldown)
      : (warmup:_value.warmup,cooldown:report);
    if(next==_value)return false;
    _value=next;return true;
  }
  void clear(){_value=emptySessionNotes;}
}
