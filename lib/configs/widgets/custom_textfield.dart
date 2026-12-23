import 'package:flutter/material.dart';
import 'package:flutter_provider_straterkit2/configs/res/color.dart';
import 'package:flutter_provider_straterkit2/configs/res/text_styles.dart';

class CustomTextFormField extends StatelessWidget {
  final String? titleText;
  final String? requiredStar;
  final String placeholder;
  final TextEditingController controller;
  final FocusNode? focusCurrent;
  final FocusNode? focusNext;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool enabled;
  final bool readOnly;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? prefixText; // mobile field: '+88 '
  final int maxLines;
  final double? width;

  const CustomTextFormField({
    super.key,
    this.titleText,
    this.requiredStar,
    required this.placeholder,
    required this.controller,
    this.focusCurrent,
    this.focusNext,
    this.validator,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.enabled = true,
    this.readOnly = false,
    this.prefixIcon,
    this.suffixIcon,
    this.prefixText,
    this.maxLines = 1,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (titleText != null && titleText!.isNotEmpty) ...[
            Text.rich(
              TextSpan(
                text: titleText,
                style: AppTextStyles.textSize14(context, weight: FontWeight.w500),
                children: [
                  if (requiredStar != null)
                    TextSpan(text: ' $requiredStar', style: const TextStyle(color: AppColors.error)),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
          TextFormField(
            controller: controller,
            focusNode: focusCurrent,
            keyboardType: keyboardType,
            maxLines: obscureText ? 1 : maxLines,
            obscureText: obscureText,
            enabled: enabled,
            readOnly: readOnly,
            validator: validator,
            onChanged: onChanged,
            textInputAction: focusNext != null ? TextInputAction.next : TextInputAction.done,
            onFieldSubmitted: (_) => focusNext?.requestFocus(),
            decoration: InputDecoration(
              hintText: placeholder,
              prefixIcon: prefixIcon,
              suffixIcon: suffixIcon,
              prefixText: prefixText,
              prefixStyle: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}