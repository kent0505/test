import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants.dart';
import 'button.dart';

enum FieldType {
  text,
  password,
  multiline,
  number,
  decimal,
  phone,
}

class Field extends StatelessWidget {
  const Field({
    super.key,
    this.controller,
    required this.hintText,
    required this.fieldType,
    this.maxLength = 50,
    this.readOnly = false,
    this.textCapitalization = TextCapitalization.sentences,
    this.prefixIcon,
    this.suffixIcon,
    this.onChanged,
    this.onTap,
  });

  final TextEditingController? controller;
  final String hintText;
  final FieldType fieldType;
  final int? maxLength;
  final bool readOnly;
  final TextCapitalization textCapitalization;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final void Function(String)? onChanged;
  final void Function()? onTap;

  static Widget icon({
    required IconData icon,
    VoidCallback? onPressed,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Button(
          onPressed: onPressed,
          child: Icon(icon),
          // child: SvgWidget(
          //   asset,
          //   color: null,
          // ),
        ),
      ],
    );
  }

  static Widget title(
    BuildContext context,
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          color: context.colors.text,
          fontSize: 16,
          fontFamily: AppFonts.main,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final keyboardType = switch (fieldType) {
      FieldType.text => TextInputType.text,
      FieldType.password => TextInputType.text,
      FieldType.multiline => TextInputType.multiline,
      FieldType.number => TextInputType.number,
      FieldType.decimal => const TextInputType.numberWithOptions(decimal: true),
      FieldType.phone => TextInputType.phone,
    };

    final inputFormatters = <TextInputFormatter>[
      LengthLimitingTextInputFormatter(maxLength),
      if (fieldType == FieldType.number) FilteringTextInputFormatter.digitsOnly,
      if (fieldType == FieldType.decimal) _SingleDotInputFormatter(),
      if (fieldType == FieldType.phone) _PhoneInputFormatter()
    ];

    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: fieldType == FieldType.password,
      readOnly: readOnly,
      showCursor: !readOnly,
      enableInteractiveSelection: !readOnly,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization,
      minLines: fieldType == FieldType.multiline ? 1 : 1,
      maxLines: fieldType == FieldType.multiline ? 8 : 1,
      style: TextStyle(
        color: colors.text,
        fontSize: 16,
        fontFamily: AppFonts.main,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      onChanged: onChanged,
      onTap: onTap,
    );
  }
}

class _SingleDotInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    String text = newValue.text.replaceAll(',', '.');
    if (RegExp(r'^[0-9]*\.?[0-9]*$').hasMatch(text)) {
      final dotCount = '.'.allMatches(text).length;
      if (dotCount > 1) return oldValue;
      return newValue.copyWith(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    }
    return oldValue;
  }
}

class _PhoneInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final text = newValue.text;
    if (text.isEmpty) return newValue;
    if (RegExp(r'^\+?[0-9]*$').hasMatch(text)) {
      if (text.contains('+') && !text.startsWith('+')) return oldValue;
      return newValue;
    }
    return oldValue;
  }
}
