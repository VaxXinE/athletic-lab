import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_tokens.dart';

enum NoticeTone { info, success, warning, danger }

class PreviewPage extends StatelessWidget {
  const PreviewPage({super.key, required this.title, required this.children});
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsets.all(constraints.maxWidth >= 600 ? AppTokens.wideInset : AppTokens.pageInset),
      child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppTokens.contentMaxWidth),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Semantics(header: true, child: Text(title, style: Theme.of(context).textTheme.headlineSmall)),
          const SizedBox(height: AppTokens.spaceLg),
          for (final child in children) ...[child, const SizedBox(height: AppTokens.spaceMd)],
        ]),
      )),
    ),
  );
}

class PreviewPanel extends StatelessWidget {
  const PreviewPanel({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return Material(
      color: p.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTokens.radiusPanel), side: BorderSide(color: p.border)),
      child: Padding(padding: const EdgeInsets.all(AppTokens.spaceLg), child: child),
    );
  }
}

class PreviewNotice extends StatelessWidget {
  const PreviewNotice({super.key, required this.title, required this.message, this.tone = NoticeTone.info});
  final String title;
  final String message;
  final NoticeTone tone;
  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    final (color, icon) = switch (tone) {
      NoticeTone.info => (p.info, Icons.info_outline),
      NoticeTone.success => (p.success, Icons.check_circle_outline),
      NoticeTone.warning => (p.warning, Icons.warning_amber_rounded),
      NoticeTone.danger => (p.danger, Icons.error_outline),
    };
    return DecoratedBox(
      decoration: BoxDecoration(color: p.raised, borderRadius: BorderRadius.circular(AppTokens.radiusControl)),
      child: Padding(padding: const EdgeInsets.all(AppTokens.spaceMd), child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          ExcludeSemantics(child: Icon(icon, color: color)),
          const SizedBox(width: AppTokens.spaceSm),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: AppTokens.label.copyWith(color: color)),
            const SizedBox(height: AppTokens.spaceXs), Text(message),
          ])),
        ],
      )),
    );
  }
}

class PreviewMetric extends StatelessWidget {
  const PreviewMetric({super.key, required this.label, required this.value, required this.unit});
  final String label;
  final String value;
  final String unit;
  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    return PreviewPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: AppTokens.label.copyWith(color: p.muted)),
      const SizedBox(height: AppTokens.spaceSm),
      Wrap(spacing: AppTokens.spaceSm, crossAxisAlignment: WrapCrossAlignment.end, children: [
        Text(value, style: AppTokens.metric.copyWith(color: p.text)),
        Text(unit, style: AppTokens.body.copyWith(color: p.muted)),
      ]),
    ]));
  }
}

class PreviewPrimaryAction extends StatelessWidget {
  const PreviewPrimaryAction({super.key, required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => FilledButton(onPressed: onPressed, child: Text(label));
}
