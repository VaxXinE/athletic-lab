/// Exact candidate seed rows; display only, not approved targets or transitions.
enum SampleDay { mon, wed, fri }
class SeedRow {
  const SeedRow(this.day, this.movement, this.setCeilings, this.target, this.rest, this.priority);
  final SampleDay day;
  final String movement, setCeilings, target, rest, priority;
}
const seedRows = <SeedRow>[
  SeedRow(SampleDay.mon, "Goblet squat", "1/2/3", "8–12", "120–180", "core"),
  SeedRow(SampleDay.mon, "Floor press", "1/2/3", "8–12", "120–180", "core"),
  SeedRow(SampleDay.mon, "One-arm row", "1/2/2", "8–12/side", "120", "core"),
  SeedRow(SampleDay.mon, "DB RDL", "1/2/3", "8–12", "120–180", "core"),
  SeedRow(SampleDay.mon, "Lateral raise", "1/1/2", "12–20", "60–90", "accessory"),
  SeedRow(SampleDay.mon, "Standing calf raise", "1/1/2", "12–20", "60–90", "accessory"),
  SeedRow(SampleDay.mon, "Dead bug", "1/1/2", "8–12/side", "45–60", "accessory"),
  SeedRow(SampleDay.wed, "Split squat", "1/2/2", "8–12/leg", "120", "core"),
  SeedRow(SampleDay.wed, "Push-up board or regression", "1/2/3", "6–15", "120", "core"),
  SeedRow(SampleDay.wed, "Bent-over row", "1/2/3", "8–12", "120–180", "core"),
  SeedRow(SampleDay.wed, "Shoulder press", "1/1/2", "8–12", "120", "core if eligible"),
  SeedRow(SampleDay.wed, "Hamstring walkout", "1/1/2", "6–10", "60–90", "accessory"),
  SeedRow(SampleDay.wed, "Lateral lunge", "1/1/1", "8–10/side", "90", "optional"),
  SeedRow(SampleDay.wed, "Bent-knee calf raise", "1/1/2", "15–20", "60", "accessory"),
  SeedRow(SampleDay.wed, "Side plank", "1/1/1", "20–40s/side", "60", "accessory"),
  SeedRow(SampleDay.fri, "Floor press", "1/1/2", "10–15", "90–120", "optional light"),
  SeedRow(SampleDay.fri, "One-arm row", "1/1/2", "10–15/side", "90–120", "optional light"),
  SeedRow(SampleDay.fri, "Reverse fly", "1/1/1", "12–20", "60–90", "optional"),
  SeedRow(SampleDay.fri, "Lateral raise", "1/1/1", "12–20", "60–90", "optional"),
  SeedRow(SampleDay.fri, "Biceps curl OR hammer curl", "1/1/2", "10–15", "60–90", "optional"),
  SeedRow(SampleDay.fri, "Triceps extension", "1/1/1", "10–15", "60–90", "optional"),
  SeedRow(SampleDay.fri, "Farmer carry", "1/1/1", "30–45s", "60–90", "optional"),
];
List<SeedRow> rowsFor(SampleDay day) => seedRows.where((r) => r.day == day).toList(growable: false);
String dayLabel(SampleDay day) => switch (day) {
  SampleDay.mon => 'Senin', SampleDay.wed => 'Rabu', SampleDay.fri => 'Jumat',
};

enum SeedCeiling { a, b, c }

/// Read-only candidate rows with stable IDs within the existing seed v0.3.
/// Not an approved prescription, set allocation or execution profile.
class CandidateRosterRow {
  const CandidateRosterRow(this.id, this.source, this.slots);
  final String id;
  final SeedRow source;
  final int slots;
}

List<CandidateRosterRow> candidateRoster(SampleDay day, SeedCeiling ceiling) {
  final rows = rowsFor(day);
  return List.unmodifiable([
    for (var i = 0; i < rows.length; i++)
      CandidateRosterRow('seed-v03-${day.name}-${i + 1}', rows[i],
        int.parse(rows[i].setCeilings.split('/')[ceiling.index])),
  ]);
}

int candidateSlotCount(SampleDay day, SeedCeiling ceiling) =>
    candidateRoster(day, ceiling).fold(0, (sum, row) => sum + row.slots);
