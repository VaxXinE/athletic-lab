import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_tokens.dart';
import 'lab_actions.dart';
import 'preview_components.dart';

class LabSectionList extends StatelessWidget {
  const LabSectionList({super.key, required this.title, required this.rows});
  final String title;
  final List<Widget> rows;
  @override
  Widget build(BuildContext context) => PreviewPanel(child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Semantics(header: true, child: Text(title, style: AppTokens.section)),
      for (final row in rows) ...[
        const SizedBox(height: AppTokens.spaceSm), row,
      ],
    ],
  ));
}

/// Read-only session specimen. Start/resume policy remains outside the card.
class LabSessionCard extends StatelessWidget {
  const LabSessionCard({super.key, required this.name, required this.contextLabel,
    required this.status, required this.onView});
  final String name;
  final String contextLabel;
  final String status;
  final VoidCallback onView;
  @override
  Widget build(BuildContext context) => PreviewPanel(child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Text(contextLabel, style: AppTokens.caption),
      Text(name, style: AppTokens.title),
      const SizedBox(height: AppTokens.spaceSm),
      Text(status),
      const SizedBox(height: AppTokens.spaceMd),
      LabAction(label: 'Lihat contoh sesi', onPressed: onView, primary: false),
    ],
  ));
}

class LabExerciseFocus extends StatelessWidget {
  const LabExerciseFocus({super.key, required this.name, required this.mode,
    required this.target, required this.previous});
  final String name;
  final String mode;
  final String target;
  final String? previous;
  @override
  Widget build(BuildContext context) => PreviewPanel(child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(name, style: AppTokens.section),
      Text(mode),
      const SizedBox(height: AppTokens.spaceMd),
      Text('Target: $target'),
      Text('Previous sebanding: ${previous ?? 'Belum ada referensi'}'),
    ],
  ));
}

/// Composes caller-supplied mode fields. No set commit or validation policy.
class LabSetEntry extends StatelessWidget {
  const LabSetEntry({super.key, required this.fields, required this.action});
  final List<Widget> fields;
  final LabAction action;
  @override
  Widget build(BuildContext context) => PreviewPanel(child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('Draft aktual · belum tersimpan', style: AppTokens.section),
      for (final field in fields) ...[const SizedBox(height: AppTokens.spaceMd), field],
      const SizedBox(height: AppTokens.spaceMd),
      action,
    ],
  ));
}

enum LabRosterState { pending, partial, skipped, confirmed }

@immutable
class LabRosterItem {
  const LabRosterItem(this.name, this.status);
  final String name;
  final LabRosterState status;
}

class LabSessionOverview extends StatelessWidget {
  const LabSessionOverview({super.key, required this.items});
  final List<LabRosterItem> items;
  @override
  Widget build(BuildContext context) => LabSectionList(
    title: 'Daftar sesi · contoh',
    rows: [
      for (final item in items)
        Text('${item.name} — ${switch (item.status) {
          LabRosterState.pending => 'Terencana',
          LabRosterState.partial => 'Sebagian (contoh)',
          LabRosterState.skipped => 'Dilewati (contoh)',
          LabRosterState.confirmed => 'Terkonfirmasi (contoh)',
        }}'),
    ],
  );
}

/// Presentation-only. Null/negative means uncertain, not zero. No clock or cue.
class LabTimer extends StatelessWidget {
  const LabTimer({super.key, required this.remainingSeconds,
    required this.onAdjust, required this.onSkip});
  final int? remainingSeconds;
  final VoidCallback onAdjust;
  final VoidCallback onSkip;
  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final seconds = remainingSeconds;
    final known = seconds != null && seconds >= 0;
    final label = known
        ? '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}'
        : '—:—';
    return PreviewPanel(child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('Timer visual · contoh', style: AppTokens.label),
        Semantics(
          label: known ? 'Sisa $seconds detik' : 'Waktu belum pasti',
          child: ExcludeSemantics(child: Text(label, style: AppTokens.timer.copyWith(color: p.text))),
        ),
        if (!known) const Text('Tinjau waktu; durasi tidak ditebak.'),
        const SizedBox(height: AppTokens.spaceMd),
        LabAction(label: known ? 'Sesuaikan contoh waktu' : 'Tinjau contoh waktu',
          primary: false, onPressed: onAdjust),
        LabAction(label: 'Lewati contoh istirahat', primary: false,
          onPressed: known ? onSkip : null,
          state: known ? LabActionState.ready : LabActionState.unavailable,
          reason: known ? null : 'Waktu perlu ditinjau terlebih dahulu.'),
      ],
    ));
  }
}

/// Shows a synthetic proposal only; decision callbacks are caller-owned.
class LabDecisionDelta extends StatelessWidget {
  const LabDecisionDelta({super.key, required this.before, required this.after,
    required this.evidence, required this.scope, required this.stale,
    required this.onAccept, required this.onDecline, required this.onDefer});
  final String before;
  final String after;
  final String evidence;
  final String scope;
  final bool stale;
  final VoidCallback onAccept;
  final VoidCallback onDecline;
  final VoidCallback onDefer;
  @override
  Widget build(BuildContext context) => PreviewPanel(child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('Usulan sintetis · belum diterapkan', style: AppTokens.section),
      Text('Saat ini: $before'),
      Text('Usulan: $after'),
      Text('Bukti: $evidence'),
      Text('Cakupan: $scope'),
      const SizedBox(height: AppTokens.spaceMd),
      LabAction(label: 'Setujui contoh', onPressed: stale ? null : onAccept,
        state: stale ? LabActionState.unavailable : LabActionState.ready,
        reason: stale ? 'Konteks berubah. Tinjau ulang.' : null),
      LabAction(label: 'Tolak contoh', primary: false, onPressed: onDecline),
      LabAction(label: 'Tunda contoh', primary: false, onPressed: onDefer),
    ],
  ));
}
