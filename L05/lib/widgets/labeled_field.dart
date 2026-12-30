// L05 · widgets/labeled_field.dart — ป้าย + ช่องกรอก (จาก L04 · ไม่ต้องแก้)
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';

class LabeledField extends StatelessWidget {
  final String label;
  final Widget child;

  const LabeledField({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: AppText.label),
        const SizedBox(height: 8),
        child,
      ],
    );
  }
}
