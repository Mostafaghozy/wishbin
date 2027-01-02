import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';

part 'custom_form_filed_state.dart';

class CustomFormFiled extends StatefulWidget {
  const CustomFormFiled({
    super.key,
    required this.hintText,
    required this.isPassword,
    this.controller,
    this.onChanged,
    this.width,
    this.readOnly = false,
    this.keyboardType,
    this.textInputAction,
    this.fillColor = Colors.white,
    this.textColor = Colors.black,
    this.suffixIcon,
    this.validator,
    this.minLines,
    this.maxLines,
    this.height = 48,
    this.padding,
  });

  final String hintText;
  final bool isPassword;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final double? width;
  final bool readOnly;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Color fillColor;
  final Color textColor;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final int? minLines;
  final int? maxLines;
  final double height;
  final EdgeInsetsGeometry? padding;

  @override
  State<CustomFormFiled> createState() => _CustomFormFiledState();
}
