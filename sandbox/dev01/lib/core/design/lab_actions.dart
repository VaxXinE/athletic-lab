import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_tokens.dart';

/// UI-only availability. Caller owns command authorization and deduplication.
enum LabActionState { ready, busy, unavailable }

class LabAction extends StatelessWidget {
  const LabAction({
    super.key,
    required this.label,
    required this.onPressed,
    this.state = LabActionState.ready,
    this.reason,
    this.primary = true,
  }) : assert(state != LabActionState.unavailable || reason != null);

  final String label;
  final VoidCallback? onPressed;
  final LabActionState state;
  final String? reason;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final enabled = state == LabActionState.ready && onPressed != null;
    final busy = state == LabActionState.busy;
    final message = busy ? 'Sedang diproses: $label' : label;
    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(
        AppTokens.touchMin,
        primary ? AppTokens.primaryActionMinHeight : AppTokens.touchMin,
      )),
      foregroundColor: WidgetStateProperty.resolveWith<Color>((states) =>
        states.contains(WidgetState.disabled) ? p.muted : primary ? p.onAccent : p.text),
      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) =>
        states.contains(WidgetState.disabled) ? p.raised : primary ? p.accent : p.surface),
      side: WidgetStateProperty.resolveWith<BorderSide>((states) => BorderSide(
        color: states.contains(WidgetState.focused)
            ? (primary && enabled ? p.onAccent : p.focus)
            : primary && enabled ? p.accent : p.border,
        width: states.contains(WidgetState.focused) ? AppTokens.focusOutline : 1,
      )),
    );
    final child = Text(message, textAlign: TextAlign.center);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (primary)
          FilledButton(onPressed: enabled ? onPressed : null, style: style, child: child)
        else
          OutlinedButton(onPressed: enabled ? onPressed : null, style: style, child: child),
        if (reason != null)
          Padding(
            padding: const EdgeInsets.only(top: AppTokens.spaceXs),
            child: Semantics(liveRegion: true, child: Text(reason!, style: AppTokens.body.copyWith(color: p.muted))),
          ),
      ],
    );
  }
}

/// Must be composed in a visible session shell, outside busy/disabled controls.
/// This widget does not save, pause or authorize a session by itself.
class LabSafetyStop extends StatelessWidget {
  const LabSafetyStop({super.key, required this.onStop, this.label = 'Hentikan aktivitas'});
  final VoidCallback onStop;
  final String label;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return OutlinedButton.icon(
      onPressed: onStop,
      style: OutlinedButton.styleFrom(
        foregroundColor: p.danger,
        side: BorderSide(color: p.danger, width: 2),
        minimumSize: const Size(AppTokens.touchMin, AppTokens.touchMin),
        padding: const EdgeInsets.all(AppTokens.spaceMd),
      ),
      icon: const Icon(Icons.stop_circle_outlined),
      label: Text(label, textAlign: TextAlign.center),
    );
  }
}

/// Only for reversible, non-protected UI choices. Not a native proof prompt.
Future<bool> showLabChoiceDialog(BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(title),
      content: SingleChildScrollView(child: Text(message)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return result ?? false;
}
