import 'package:flutter/material.dart';
import 'app_palette.dart';
import 'app_tokens.dart';
import 'preview_components.dart';

class LabMetricCard extends StatelessWidget {
  const LabMetricCard({super.key, required this.label, required this.value,
    required this.unit, required this.contextLabel, required this.coverage});
  final String label;
  final String? value;
  final String unit;
  final String contextLabel;
  final String coverage;
  @override
  Widget build(BuildContext context) => PreviewPanel(child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(label, style: AppTokens.label),
      Text(value == null ? 'Belum diketahui' : '$value $unit', style: AppTokens.title),
      Text(contextLabel),
      Text(coverage),
    ],
  ));
}

@immutable
class LabChartPoint {
  const LabChartPoint(this.label, this.count);
  final String label;
  final int? count;
}

/// Bounded count fixture chart, not a general analytics engine.
/// Values outside the declared display range are explicitly unavailable.
class LabCountChart extends StatelessWidget {
  const LabCountChart({super.key, required this.points, required this.maximum,
    required this.unit}) : assert(maximum > 0);
  final List<LabChartPoint> points;
  final int maximum;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final p = AppPalette.of(context);
    bool valid(int? value) => maximum > 0 && value != null && value >= 0 && value <= maximum;
    return PreviewPanel(child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        const Text('Perbandingan contoh', style: AppTokens.section),
        Text('Skala 0–$maximum $unit'),
        const SizedBox(height: AppTokens.spaceSm),
        for (final point in points) ...[
          Text(point.label),
          if (valid(point.count))
            ExcludeSemantics(child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FractionallySizedBox(
                widthFactor: point.count! / maximum,
                child: Container(height: 12, color: p.accent),
              ),
            ))
          else
            const Text('Celah · tidak tersedia'),
          Text(valid(point.count) ? '${point.count} $unit' : 'Belum diketahui'),
          const SizedBox(height: AppTokens.spaceSm),
        ],
        const Text('Tabel nilai tepat', style: AppTokens.label),
        for (final point in points)
          Text('${point.label}: ${valid(point.count) ? '${point.count} $unit' : 'Belum diketahui'}'),
      ],
    ));
  }
}
