import '../app_section.dart';
import 'context_registry.dart';
import '../../features/profile/domain/sample_profile.dart';
import '../../features/measurements/domain/sample_body_mass.dart';
import '../../features/workout/domain/sample_session_notes.dart';
import '../../features/catalog/domain/sample_equipment.dart';
import '../../features/program/domain/sample_plan_edit.dart';
import '../../features/intelligence/domain/sample_review.dart';
import '../../features/intelligence/domain/sample_assistant.dart';
import '../../features/sport/domain/sample_sport.dart';
import '../../features/readiness/domain/sample_readiness.dart';
import '../../features/intelligence/domain/sample_evidence.dart';
import '../../features/workout/domain/sample_rest.dart';
import '../../features/workout/application/sample_workout.dart';
import '../../features/workout/domain/training_values.dart';
import '../../features/program/domain/sample_program.dart';
import '../../features/catalog/domain/sample_catalog.dart';

enum PreviewRoot { boot, locked, recovery, maintenance, onboarding, ready }
enum PreviewSession { idle, active, paused }

/// Pure Dart synthetic coordinator; no native auth, persistence, or real policy.
class PreviewNavigation {
  static const roots = <AppSection, String>{
    AppSection.home: 'home', AppSection.program: 'program',
    AppSection.workout: 'train', AppSection.progress: 'progress',
    AppSection.profile: 'profile',
  };
  static const setup = ['setup-profile', 'setup-gear', 'setup-plan'];
  PreviewRoot _root = PreviewRoot.boot;
  PreviewSession _session = PreviewSession.idle;
  AppSection _branch = AppSection.home;
  bool _hold = false;
  bool _help = false;
  int _step = 0;
  bool _finished = false;
  final bodyMass = SampleBodyMass();
  bool _massMutation(bool Function() mutation) => ready && current == 'measurements' && mutation();
  bool prepareBodyMass() => _massMutation(bodyMass.prepare);
  bool editBodyMass(String value) => _massMutation(() => bodyMass.edit(value));
  bool captureBodyMass() => _massMutation(bodyMass.capture);
  bool cancelBodyMass() => _massMutation(bodyMass.cancel);
  final workout = SampleWorkout();
  final sessionNotes = SampleSessionNotes();
  bool reportSessionPart(SessionPart part, PartReport report) {
    if (!ready || current != 'active' || _session != PreviewSession.active || _hold) return false;
    if (sessionNotes.setReport(part, report)) {
      _sessionRevision++; _planContextRevision++;
    }
    return true;
  }
  bool discardPausedDraft(String id) {
    if (!ready || current != 'train' || _session != PreviewSession.paused ||
        !workout.hasDraftFor(id)) return false;
    if (!workout.select(id)) return false;
    workout.discardDraft();
    return true;
  }
  bool finishPausedFixture() {
    if (!ready || current != 'train' || _session != PreviewSession.paused) return false;
    return _sealFixture();
  }
  bool _expandedFixture = false;
  bool get expandedFixture => _expandedFixture;
  final _excludedFixtureSlots = <String>{};
  List<TrainingTarget> get availableFixtureSlots =>
      _expandedFixture ? expandedSampleTargets : sampleTargets;
  List<TrainingTarget> get selectedFixtureSlots => List.unmodifiable(
      availableFixtureSlots.where((t) => !_excludedFixtureSlots.contains(t.id)));
  bool setFixtureSlot(String id, bool included) {
    if (!ready || current != 'train' || _session != PreviewSession.idle || _hold ||
        !availableFixtureSlots.any((t) => t.id == id)) return false;
    if (included) { _excludedFixtureSlots.remove(id); return true; }
    if (!_excludedFixtureSlots.contains(id) && selectedFixtureSlots.length <= 1) return false;
    _excludedFixtureSlots.add(id); return true;
  }
  bool selectFixtureSize(bool expanded) {
    if (!ready || current != 'train' || _session != PreviewSession.idle || _hold) return false;
    if (_expandedFixture != expanded) _excludedFixtureSlots.clear();
    _expandedFixture = expanded;
    return true;
  }
  final history = SampleHistory();
  SampleReview? _review;
  SampleReview? get review => ready && current == 'decision-review' ? _review : null;
  ReviewStamp get reviewStamp => (history: history.revision, readiness: readiness.revision,
    sport: sport.revision, gear: gear.revision, profile: profile.revision, run: _runSequence, session: _session.name, lifecycle: _sessionRevision);
  bool captureReview(String slotId) {
    if (!ready || current != 'decision-review' || !expandedSampleTargets.any((t) => t.id == slotId)) return false;
    _review = SampleReview(slotId: slotId, stamp: reviewStamp, assessment: assessSample(history, slotId));
    return true;
  }
  bool respondReview(ReviewChoice choice) {
    if (!ready || current != 'decision-review') return false;
    return _review?.respond(reviewStamp, choice) ?? false;
  }
  final _historySelections = <AppSection, int>{};
  int? get selectedHistory => ready ? _historySelections[_branch] : null;
  bool openHistoryDetail(int sequence) {
    if (current != 'history' || history.find(sequence) == null || !open('history-detail')) return false;
    _historySelections[_branch] = sequence;
    return true;
  }
  bool correctHistory(int sequence, int revision, String slot, Field field, int value) =>
      _correctHistory(sequence, revision, slot, field, value);
  bool _correctHistory(int sequence, int revision, String slot, Field field, int value) {
    if (!ready || current != 'correct-actual' || selectedHistory != sequence ||
        !history.correct(sequence, revision, slot, field, value)) return false;
    _planContextRevision++; return true;
  }
  final profile = SampleProfile();
  bool get canEditProfile => !_help && ((_root == PreviewRoot.onboarding && current == 'setup-profile') ||
    (ready && (current == 'profile' || current == 'goals') && _session == PreviewSession.idle));
  bool setProfileMinutes(int? value) {
    if(!canEditProfile)return false;
    final before=profile.revision;
    final ok=profile.setMinutes(value);
    if(profile.revision!=before)_planContextRevision++;
    return ok;
  }
  bool setProfileInterest(FixtureGoal? value) {
    if(!canEditProfile)return false;
    final before=profile.revision;
    profile.setInterest(value);
    if(profile.revision!=before)_planContextRevision++;
    return true;
  }
  final gear = SampleEquipment();
  bool setGearPlateCount(int? value) {
    if(!canEditGear)return false;
    final before=gear.revision;
    final ok=gear.setPlateCount(value);
    if(gear.revision!=before)_planContextRevision++;
    return ok;
  }
  bool get canEditGear => ready && current == 'equipment' && _session == PreviewSession.idle && !_hold;
  bool setGearMass(FixtureGearFact fact, int? value) {
    if (!canEditGear) return false;
    final before = gear.revision;
    final ok = gear.setMass(fact, value);
    if (gear.revision != before) _planContextRevision++;
    return ok;
  }
  bool setGearPairs(int? value) {
    if (!canEditGear) return false;
    final before = gear.revision;
    final ok = gear.setPairs(value);
    if (gear.revision != before) _planContextRevision++;
    return ok;
  }
  bool setGearBasis(FixtureRatingBasis value) {
    if (!canEditGear) return false;
    final before = gear.revision;
    gear.setBasis(value);
    if (gear.revision != before) _planContextRevision++;
    return true;
  }
  final readiness = SampleReadiness();
  final sport = SampleSport();
  bool _sportMutation(bool Function() mutation) {
    if (!ready || current != 'sport-log') return false;
    if (!mutation()) return false;
    _planContextRevision++; return true;
  }
  bool prepareSportEvent() => _sportMutation(sport.prepare);
  bool captureSportEvent() => _sportMutation(sport.capture);
  bool cancelSportEvent() => _sportMutation(sport.cancel);
  bool selectSport(SportScenario scenario) {
    if (!ready || current != 'sport-log') return false;
    sport.select(scenario);
    _planContextRevision++;
    return true;
  }
  bool setFatigue(SampleRegion region, FatigueReport value) {
    if (!ready || current != 'readiness') return false;
    readiness.setReport(region, value);
    _planContextRevision++;
    return true;
  }
  int _runSequence = 0;
  int _sessionRevision = 0;
  final rest = SampleRest();
  bool get canUseRest => ready && current == 'rest' && _session == PreviewSession.active && !_hold;
  bool startRest(int now) => canUseRest && rest.start(now, slotId: workout.target.id, observed: workout.actual != null);
  bool skipRest(int now) => canUseRest && rest.skip(now);
  void reviewRest() { if (canUseRest) rest.reset(); }
  bool get canEditSet => ready && current == 'set-entry' && _session == PreviewSession.active && !_hold;
  bool selectTarget(String id) => ready && current == 'active' && _session == PreviewSession.active && !_hold && workout.select(id);
  bool editSet(Field field, String value) => canEditSet && workout.edit(field, value);
  bool editRir(String value) => canEditSet && workout.editRir(value);
  void _actualChanged() { _sessionRevision++; _planContextRevision++; }
  RecordResult recordSet() {
    if (!canEditSet) return RecordResult.blocked;
    final result = workout.record();
    if (result == RecordResult.recorded) _actualChanged();
    return result;
  }
  bool skipSet() {
    if (!canEditSet || !workout.skip()) return false;
    _actualChanged();
    return true;
  }
  void discardSetDraft() { if (canEditSet) workout.discardDraft(); }
  int _planContextRevision = 0;
  SamplePlanEdit? _planDraft;
  int get planContextRevision => _planContextRevision;
  SamplePlanEdit? get planDraft => ready && current == 'plan-edit' ? _planDraft : null;
  bool proposePlanEdit(String id, int after) {
    if (!ready || current != 'plan-edit' || _hold) return false;
    final proposed = SamplePlanEdit.propose(_day, _ceiling, id, after, _planContextRevision);
    if (proposed == null) return false;
    _planDraft = proposed; return true;
  }
  bool respondPlanEdit(PlanDraftResponse value) =>
      ready && current == 'plan-edit' && _planDraft?.respond(value, _planContextRevision) == true;
  SampleDay _day = SampleDay.mon;
  SeedCeiling _ceiling = SeedCeiling.a;
  SeedCeiling get ceiling => _ceiling;
  bool selectCeiling(SeedCeiling value) {
    if (!ready || current != 'plan-detail') return false;
    if (_ceiling != value) _planContextRevision++;
    _ceiling = value;
    return true;
  }
  SampleDay get day => _day;
  bool selectDay(SampleDay day) {
    if (!ready || current != 'program') return false;
    if (_day != day) _planContextRevision++;
    _day = day;
    return true;
  }
  final _guideIds = <AppSection, String>{};
  String? get guideId => current == 'guide' ? _guideIds[_branch] : null;
  final _stacks = <AppSection, List<String>>{
    for (final entry in roots.entries) entry.key: [entry.value],
  };
  PreviewRoot get root => _root;
  PreviewSession get session => _session;
  AppSection get branch => _branch;
  bool get hold => _hold;
  bool get ready => _root == PreviewRoot.ready;
  bool get finished => _finished;
  String get current {
    if (_help) return 'public-help';
    return switch (_root) {
      PreviewRoot.boot => 'boot',
      PreviewRoot.locked => 'locked',
      PreviewRoot.recovery => 'recovery',
      PreviewRoot.maintenance => 'maintenance',
      PreviewRoot.onboarding => setup[_step],
      PreviewRoot.ready => _stacks[_branch]!.last,
    };
  }
  bool get canBack => _help ||
      (_root == PreviewRoot.onboarding && _step > 0) ||
      (ready && _stacks[_branch]!.length > 1);

  void _clearStacks() {
    _branch = AppSection.home;
    _day = SampleDay.mon;
    _ceiling = SeedCeiling.a;
    _planContextRevision++;
    _planDraft = null;
    _guideIds.clear();
    _review = null;
    _historySelections.clear();
    for (final entry in roots.entries) {
      _stacks[entry.key] = [entry.value];
    }
  }

  /// Reviewer-only fixture transition, never an authentication result.
  void enterRoot(PreviewRoot value) {
    if (value == PreviewRoot.ready) return;
    rest.interrupt();
    _sessionRevision++;
    _planContextRevision++;

    if (value == PreviewRoot.locked) {
      if (_session == PreviewSession.active) _session = PreviewSession.paused;
    } else {
      _session = PreviewSession.idle;
      workout.reset();
      sessionNotes.clear();
      _expandedFixture = false;
      _excludedFixtureSlots.clear();
      history.clear();
      bodyMass.clear();
      readiness.clear();
      gear.clear();
      profile.clear();
      sport.clear();
      rest.reset();
      _hold = false;
      _finished = false;
    }
    _root = value;
    _step = 0;
    _help = false;
    _clearStacks();
  }

  bool openReadyFixture() {
    if (_help || (_root != PreviewRoot.boot && _root != PreviewRoot.locked)) return false;
    _root = PreviewRoot.ready;
    _clearStacks();
    return true;
  }

  bool beginSetup() {
    if (_root != PreviewRoot.boot || _help) return false;
    enterRoot(PreviewRoot.onboarding);
    return true;
  }

  bool nextSetup() {
    if (_root != PreviewRoot.onboarding || _help) return false;
    if (_step < setup.length - 1) {
      _step++;
    } else {
      _root = PreviewRoot.ready;
      _clearStacks();
    }
    return true;
  }

  bool openHelp() {
    if (ready || _help) return false;
    _help = true;
    return true;
  }

  /// Explicit paused-session shortcut; never resumes or discards actuals/drafts.
  bool reviewPausedSession() {
    if (!ready || _session != PreviewSession.paused) return false;
    _dropScoped();
    _stacks[AppSection.workout] = ['train'];
    _branch = AppSection.workout;
    return true;
  }

  bool select(AppSection branch) {
    if (!ready) return false;
    if (current == 'rest' && branch != _branch) rest.interrupt();
    // Scoped specimens never survive switching branches.
    if (branch != _branch) _dropScoped();
    _branch = branch;
    return true;
  }

  void _dropScoped() {
    for (final stack in _stacks.values) {
      final index = stack.indexWhere((id) => labContexts[id]!.scope == ContextScope.scoped);
      if (index >= 1) stack.removeRange(index, stack.length);
    }
  }

  bool canOpen(String id) {
    if (!ready) return false;
    final target = labContexts[id];
    if (target == null || !labContexts[current]!.links.contains(id)) return false;
    if (target.scope == ContextScope.safe || target.scope == ContextScope.bootstrap) return false;
    if (target.scope == ContextScope.session && (_session != PreviewSession.active || _hold)) return false;
    // A scoped destination renders only a generic HOLD specimen. No proof or operation.
    if (id == 'summary' && !_finished) return false;
    return true;
  }

  bool open(String id) {
    if (!canOpen(id)) return false;
    if (current == 'rest') rest.interrupt();
    if (id == 'guide') {
      _guideIds.remove(_branch);
      if (current == 'active' && catalogById(workout.target.exerciseId) != null) {
        _guideIds[_branch] = workout.target.exerciseId;
      }
    }
    if (id == 'history-detail') {
      _historySelections.remove(_branch);
      if (history.sessions.isNotEmpty) _historySelections[_branch] = history.sessions.last.sequence;
    }
    _stacks[_branch]!.add(id);
    return true;
  }

  bool openCatalogGuide(String id) {
    if (current != 'catalog' || catalogById(id) == null || !open('guide')) return false;
    _guideIds[_branch] = id;
    return true;
  }

  bool back() {
    if (_help) { _help = false; return true; }
    if (_root == PreviewRoot.onboarding && _step > 0) { _step--; return true; }
    if (!ready || _stacks[_branch]!.length <= 1) return false;
    if (current == 'rest') rest.interrupt();
    _stacks[_branch]!.removeLast();
    return true;
  }

  void _dropSessionRoutes() {
    for (final stack in _stacks.values) {
      final index = stack.indexWhere((id) => labContexts[id]!.scope == ContextScope.session);
      if (index >= 1) stack.removeRange(index, stack.length);
    }
  }

  bool startOrResume() {
    if (!ready || current != 'train' || _hold) return false;
    if (_session == PreviewSession.idle) { workout.reset(expanded: _expandedFixture, includedSlots: selectedFixtureSlots.map((t) => t.id).toSet()); sessionNotes.clear(); rest.reset(); _runSequence++; }
    rest.interrupt();
    _sessionRevision++;
    _planContextRevision++;
    _session = PreviewSession.active;
    _finished = false;
    _dropSessionRoutes();
    _stacks[AppSection.workout] = ['train', 'active'];
    _branch = AppSection.workout;
    return true;
  }

  bool pause() {
    if (!ready || _session != PreviewSession.active) return false;
    rest.interrupt();
    _sessionRevision++;
    _planContextRevision++;
    _session = PreviewSession.paused;
    _dropSessionRoutes();
    return true;
  }

  bool setHold(bool value) {
    if (!ready || current != 'readiness') return false;
    if (_hold != value) readiness.restrictionChanged();
    if (_hold != value) _planContextRevision++;
    _hold = value;
    if (value) {
      // A readiness screen reached from an active session must remain reviewable.
      // Drop the session routes, then retain only the legal readiness child of train.
      final origin = _branch;
      final wasActive = _session == PreviewSession.active;
      pause();
      if (wasActive && origin == AppSection.workout && current == 'train') {
        _stacks[origin]!.add('readiness');
      }
    }
    return true;
  }

  bool finishFixture() {
    if (!ready || current != 'session-actions' || _session != PreviewSession.active) return false;
    return _sealFixture();
  }
  bool _sealFixture() {
    if (workout.hasDrafts || !history.canCaptureSequence(_runSequence)) return false;
    rest.reset();
    workout.seal();
    if (!history.capture(_runSequence, workout, notes: sessionNotes.value)) return false;
    _sessionRevision++;
    _planContextRevision++;
    _session = PreviewSession.idle;
    _finished = true;
    _dropSessionRoutes();
    _branch = AppSection.workout;
    _stacks[_branch] = ['train', 'summary'];
    return true;
  }
}
