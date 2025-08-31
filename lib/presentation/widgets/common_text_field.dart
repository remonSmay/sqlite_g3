import 'package:flutter/material.dart';
import 'package:sqlite_g3/resources/app_text_style.dart';
import 'package:sqlite_g3/utils/app_validator.dart';

class CommonTextField extends StatefulWidget {
  const CommonTextField({
    super.key,
    this.hintText,
    this.controller,
    this.singleLine = true,
    this.validator,
    this.fieldName = 'This field',
    this.isTitle = false,
  });

  final String? hintText;
  final TextEditingController? controller;
  final bool? singleLine;
  final String? Function(String?)? validator;
  final String? fieldName;
  final bool? isTitle;

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: widget.isTitle == true
          ? AppTextStyle.whiteColorRegular24
          : AppTextStyle.whiteColorRegular16,
      keyboardType: TextInputType.text,
      maxLines: widget.singleLine == true ? 1 : 5,
      controller: widget.controller,
      validator:
          widget.validator ??
          (value) => AppValidator.validateNotEmpty(value, widget.fieldName!),
      decoration: InputDecoration(border: InputBorder.none,
        hintText: widget.hintText,
        hintStyle: widget.isTitle == true
            ? AppTextStyle.whiteColorRegular24
            : AppTextStyle.whiteColorRegular16,
      ),
    );
  }
}
