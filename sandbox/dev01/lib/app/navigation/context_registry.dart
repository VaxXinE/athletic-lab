/// Conceptual IA keys from approved UX02. Not production route/auth contracts.
enum ContextScope { safe, bootstrap, privatePreview, session, scoped }

class LabContext {
  const LabContext(this.id, this.label, this.scope, this.group, this.links);
  final String id;
  final String label;
  final ContextScope scope;
  final String group;
  final List<String> links;
}

const labContexts = <String, LabContext>{
  "boot": LabContext("boot", "Pemeriksaan awal", ContextScope.safe, "Safe root", []),
  "locked": LabContext("locked", "Aplikasi terkunci", ContextScope.safe, "Safe root", []),
  "recovery": LabContext("recovery", "Pemulihan", ContextScope.safe, "Safe root", []),
  "maintenance": LabContext("maintenance", "Operasi data berlangsung", ContextScope.safe, "Safe root", []),
  "public-help": LabContext("public-help", "Bantuan aman", ContextScope.safe, "Safe root", []),
  "setup-profile": LabContext("setup-profile", "Profil awal & batasan", ContextScope.bootstrap, "Onboarding", []),
  "setup-gear": LabContext("setup-gear", "Peralatan awal", ContextScope.bootstrap, "Onboarding", []),
  "setup-plan": LabContext("setup-plan", "Tinjau program awal", ContextScope.bootstrap, "Onboarding", []),
  "home": LabContext("home", "Hari ini", ContextScope.privatePreview, "Beranda", ["readiness","decision-review","sport-schedule","backup"]),
  "readiness": LabContext("readiness", "Kesiapan & batasan", ContextScope.privatePreview, "Shared training context", []),
  "program": LabContext("program", "Program & jadwal", ContextScope.privatePreview, "Program", ["plan-detail","cycle-review","plan-edit","catalog","sport-schedule","readiness"]),
  "plan-detail": LabContext("plan-detail", "Rincian sesi terencana", ContextScope.privatePreview, "Program", ["guide","plan-edit","readiness"]),
  "cycle-review": LabContext("cycle-review", "Tinjauan fase & siklus", ContextScope.privatePreview, "Program", ["decision-review"]),
  "plan-edit": LabContext("plan-edit", "Sesuaikan program", ContextScope.privatePreview, "Program", ["decision-review"]),
  "catalog": LabContext("catalog", "Pustaka latihan", ContextScope.privatePreview, "Program", ["guide"]),
  "guide": LabContext("guide", "Panduan gerakan", ContextScope.privatePreview, "Program", []),
  "sport-schedule": LabContext("sport-schedule", "Jadwal voli & pemulihan", ContextScope.privatePreview, "Program", ["sport-log","readiness"]),
  "sport-log": LabContext("sport-log", "Catat aktivitas voli", ContextScope.privatePreview, "Program", []),
  "train": LabContext("train", "Sesi latihan", ContextScope.privatePreview, "Latihan", ["readiness","summary"]),
  "active": LabContext("active", "Latihan aktif", ContextScope.session, "Latihan", ["set-entry","rest","session-actions","guide","readiness"]),
  "set-entry": LabContext("set-entry", "Catat set", ContextScope.session, "Latihan", ["rest"]),
  "rest": LabContext("rest", "Istirahat", ContextScope.session, "Latihan", []),
  "session-actions": LabContext("session-actions", "Opsi sesi & penghentian", ContextScope.session, "Latihan", ["decision-review"]),
  "summary": LabContext("summary", "Ringkasan sesi", ContextScope.privatePreview, "Latihan", ["decision-review","history-detail"]),
  "decision-review": LabContext("decision-review", "Tinjau rekomendasi", ContextScope.privatePreview, "Shared training context", []),
  "progress": LabContext("progress", "Ringkasan progres", ContextScope.privatePreview, "Progres", ["metric-detail","history","measurements"]),
  "metric-detail": LabContext("metric-detail", "Rincian metrik & laporan", ContextScope.privatePreview, "Progres", []),
  "history": LabContext("history", "Riwayat sesi", ContextScope.privatePreview, "Progres", ["history-detail"]),
  "history-detail": LabContext("history-detail", "Rincian riwayat", ContextScope.privatePreview, "Progres", ["correct-actual","guide"]),
  "correct-actual": LabContext("correct-actual", "Koreksi catatan", ContextScope.privatePreview, "Progres", []),
  "measurements": LabContext("measurements", "Pengukuran opsional", ContextScope.privatePreview, "Progres", []),
  "profile": LabContext("profile", "Profil & pengaturan", ContextScope.privatePreview, "Profil", ["equipment","goals","preferences","backup","security","data-management","help-credits","readiness"]),
  "equipment": LabContext("equipment", "Peralatan", ContextScope.privatePreview, "Profil", []),
  "goals": LabContext("goals", "Tujuan & prioritas", ContextScope.privatePreview, "Profil", ["decision-review"]),
  "preferences": LabContext("preferences", "Preferensi", ContextScope.privatePreview, "Profil", []),
  "backup": LabContext("backup", "Cadangan & pemulihan", ContextScope.privatePreview, "Profil", ["export","import"]),
  "export": LabContext("export", "Buat cadangan", ContextScope.scoped, "Profil", []),
  "import": LabContext("import", "Pilih cadangan", ContextScope.privatePreview, "Profil", ["restore-preview"]),
  "restore-preview": LabContext("restore-preview", "Tinjau pemulihan", ContextScope.scoped, "Profil", []),
  "security": LabContext("security", "Keamanan aplikasi", ContextScope.privatePreview, "Profil", ["key-rotation"]),
  "key-rotation": LabContext("key-rotation", "Perbarui perlindungan kunci", ContextScope.scoped, "Profil", []),
  "data-management": LabContext("data-management", "Kelola data", ContextScope.privatePreview, "Profil", ["deletion-preview","reset-confirm"]),
  "deletion-preview": LabContext("deletion-preview", "Tinjau penghapusan", ContextScope.scoped, "Profil", []),
  "reset-confirm": LabContext("reset-confirm", "Reset data lokal", ContextScope.scoped, "Profil", []),
  "help-credits": LabContext("help-credits", "Bantuan, privasi & kredit", ContextScope.privatePreview, "Profil", []),
};
