import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';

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

class _CustomFormFiledState extends State<CustomFormFiled> {
  late bool _isObscure;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.isPassword;
  }

  void _toggleObscure() {
    setState(() {
      _isObscure = !_isObscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width ?? double.infinity,
      child: TextFormField(
        controller: widget.controller,
        onChanged: widget.onChanged,
        readOnly: widget.readOnly,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        validator: widget.validator,
        minLines: widget.minLines,
        maxLines: widget.isPassword ? 1 : widget.maxLines,
        cursorHeight: 18,
        cursorWidth: 1,
        cursorColor: Colors.black,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: widget.textColor,
          fontFamily: "Urbanist",
        ),
        obscureText: _isObscure,
        decoration: InputDecoration(
          border: InputBorder.none,

          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          hintText: widget.hintText,
          hintStyle: const TextStyle(
            fontSize: 14,
            fontFamily: "Urbanist",
            fontWeight: FontWeight.w400,
          ),
          filled: true,
          fillColor: widget.fillColor,
          contentPadding:
              widget.padding ??
              const EdgeInsets.symmetric(horizontal: 10, vertical: 0),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade400, width: 0.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade400, width: 0.5),
          ),
          suffixIconColor: AppColors.primary,

          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: _toggleObscure,
                  icon: Icon(
                    size: 20,
                    _isObscure
                        ? CupertinoIcons.eye_slash_fill
                        : CupertinoIcons.eye_solid,
                  ),
                )
              : widget.suffixIcon,
        ),
      ),
    );
  }
}
