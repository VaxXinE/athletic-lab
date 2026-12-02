import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_tokens.dart';

/// The caller owns controller, focus, validation and value conversion.
/// No rounding, numeric parsing, or domain ranges are imposed by this widget.
class LabInput extends StatelessWidget {
  const LabInput({
    super.key, required this.label, required this.controller,
    required this.focusNode, required this.onChanged,
    this.unit, this.error, this.enabled = true, this.keyboardType,
  });
  final String label;
  final String? unit;
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final String? error;
  final bool enabled;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final caption = unit == null ? label : '$label ($unit)';
    OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusControl),
        borderSide: BorderSide(color: color, width: width),
      );
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(caption, style: AppTokens.label.copyWith(color: p.text)),
      const SizedBox(height: AppTokens.spaceXs),
      TextField(
        key: PageStorageKey('input/$caption'),
        controller: controller,
        focusNode: focusNode,
        onChanged: onChanged,
        enabled: enabled,
        keyboardType: keyboardType,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          labelText: caption,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          filled: true, fillColor: p.surface,
          constraints: const BoxConstraints(minHeight: AppTokens.touchMin),
          border: border(p.border), enabledBorder: border(p.border),
          focusedBorder: border(p.focus, AppTokens.focusOutline),
          disabledBorder: border(p.border),
          errorBorder: border(p.danger),
          focusedErrorBorder: border(p.danger, AppTokens.focusOutline),
          labelStyle: TextStyle(color: p.muted),
          error: error == null ? null : Semantics(
            liveRegion: true,
            child: Text(error!, style: AppTokens.caption.copyWith(color: p.danger)),
          ),
        ),
      ),
    ]);
  }
}

class LabSelection<T extends Object> extends StatelessWidget {
  const LabSelection({super.key, required this.label, required this.options,
    required this.selected, required this.onSelected});
  final String label;
  final Map<T, String> options;
  final T? selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: AppTokens.label),
      const SizedBox(height: AppTokens.spaceSm),
      if (MediaQuery.textScalerOf(context).scale(14) > 21)
        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final entry in options.entries)
            Padding(padding: const EdgeInsets.only(bottom: AppTokens.spaceXs), child: Semantics(
              selected: selected == entry.key,
              child: OutlinedButton(
                onPressed: () => onSelected(entry.key),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(AppTokens.touchMin, AppTokens.touchMin),
                  foregroundColor: selected == entry.key ? p.onAccent : p.text,
                  backgroundColor: selected == entry.key ? p.accent : p.surface,
                  side: BorderSide(color: p.border),
                ),
                child: Row(children: [
                  ExcludeSemantics(child: Icon(selected == entry.key ? Icons.check_circle_outline : Icons.radio_button_unchecked)),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(child: Text(entry.value, softWrap: true)),
                ]),
              ),
            )),
        ])
      else Wrap(spacing: AppTokens.spaceSm, runSpacing: AppTokens.spaceSm, children: [
        for (final entry in options.entries)
          Semantics(
            selected: selected == entry.key,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: AppTokens.touchMin),
              child: ChoiceChip(
                label: Text(entry.value),
                selected: selected == entry.key,
                onSelected: (_) => onSelected(entry.key),
                showCheckmark: true,
                checkmarkColor: p.onAccent,
                selectedColor: p.accent,
                backgroundColor: p.surface,
                labelStyle: TextStyle(color: selected == entry.key ? p.onAccent : p.text),
                side: BorderSide(color: p.border),
                materialTapTargetSize: MaterialTapTargetSize.padded,
                visualDensity: VisualDensity.standard,
              ),
            ),
          ),
      ]),
    ]);
  }
}
