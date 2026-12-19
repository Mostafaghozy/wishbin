import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.color,
    this.size,
    this.weight,
    this.align,
    this.fontFamily,
    this.maxLines,
    this.overflow,
  });

  final String text;
  final String? fontFamily;
  final Color? color;
  final double? size;
  final FontWeight? weight;
  final TextAlign? align;
  final int? maxLines;
  final TextOverflow? overflow;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      maxLines: maxLines,
      overflow: overflow,
      style: TextStyle(
        color: color,
        fontSize: size ?? 14,
        fontWeight: weight ?? FontWeight.w700,
        fontFamily: fontFamily ?? "Urbanist",
      ),
    );
  }
}
