import 'package:flutter/material.dart';
import 'package:wishbin/core/constants/app_colors.dart';

class CustomInkWell extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? splashColor;
  final Color? highlightColor;

  const CustomInkWell({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadius,
    this.padding,
    this.splashColor,
    this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {
    final content = padding == null
        ? child
        : Padding(padding: padding!, child: child);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
        splashColor:
            splashColor ?? AppColors.primary.withValues(alpha: 0.18),
        highlightColor:
            highlightColor ?? AppColors.primary.withValues(alpha: 0.10),
        child: content,
      ),
    );
  }
}
