import 'package:flutter/material.dart';
import 'preview_components.dart';

/// Intentionally contains no callback, private values, picker or proof prompt.
class ProtectedHoldPanel extends StatelessWidget {
  const ProtectedHoldPanel({super.key});
  @override
  Widget build(BuildContext context) => const PreviewNotice(
    title: 'Operasi masih HOLD',
    tone: NoticeTone.warning,
    message: 'Provider, native proof dan durable confirmation belum tersedia. '
        'Tidak ada operasi data nyata atau akses ke data privat.',
  );
}
