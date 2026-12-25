import 'package:flutter/material.dart';

import '../../app/theme/tokens.dart';

class MQTextField extends StatelessWidget {
  const MQTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.errorText,
    this.onChanged,
    this.maxLength,
  });

  final String label;
  final TextEditingController controller;
  final String? hint;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final int? maxLength;

  static OutlineInputBorder _border(Color color, double width) =>
      OutlineInputBorder(
        borderRadius: MQRadius.all,
        borderSide: BorderSide(color: color, width: width),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: MQText.label),
        const SizedBox(height: MQSpace.s),
        TextField(
          controller: controller,
          onChanged: onChanged,
          maxLength: maxLength,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          style: MQText.body,
          cursorColor: MQColors.deep,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: MQText.bodyMuted,
            errorText: errorText,
            errorStyle: MQText.caption.copyWith(color: MQColors.danger),
            filled: true,
            fillColor: MQColors.surface,
            counterText: '',
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            border: _border(MQColors.rule, 1),
            enabledBorder: _border(MQColors.rule, 1),
            focusedBorder: _border(MQColors.deep, 2),
            errorBorder: _border(MQColors.danger, 1),
            focusedErrorBorder: _border(MQColors.danger, 2),
          ),
        ),
      ],
    );
  }
}
