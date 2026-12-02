/// Categorical fixture observations only. Not a diagnosis or clearance.
enum SampleRegion { shoulder, knee, ankle, calf, hip }
enum FatigueReport { unknown, reported, noneReported }
class SampleReadiness {
  final _reports = <SampleRegion, FatigueReport>{};
  int _revision = 0;
  int get revision => _revision;
  FatigueReport reportFor(SampleRegion region) => _reports[region] ?? FatigueReport.unknown;
  void setReport(SampleRegion region, FatigueReport report) {
    if (reportFor(region) == report) return;
    _reports[region] = report;
    _revision++;
  }
  void restrictionChanged() { _revision++; }
  void clear() { _reports.clear(); _revision++; }
  bool get clearance => false;
}
