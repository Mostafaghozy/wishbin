part of 'custom_form_filed.dart';

class _CustomFormFiledState extends State<CustomFormFiled>
    with SingleTickerProviderStateMixin {
  late bool _isObscure;
  String? _errorText;
  late final AnimationController _shake;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.isPassword;
    _shake = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _shake.dispose();
    super.dispose();
  }

  void _toggleObscure() {
    setState(() => _isObscure = !_isObscure);
  }

  String? _validate(String? value) {
    final error = widget.validator?.call(value);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _errorText == error) return;

      final shouldShake = _errorText == null && error != null;
      setState(() => _errorText = error);
      if (shouldShake) _shake.forward(from: 0);
    });
    return error;
  }

  void _clearError() {
    _shake
      ..stop()
      ..value = 0;
    if (_errorText != null) {
      setState(() => _errorText = null);
    }
  }

  OutlineInputBorder _border(Color color, [double width = 0.5]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  Widget _buildField({
    required double fontSize,
    required double lineHeight,
    required double verticalPadding,
    required Color errorColor,
  }) {
    return AnimatedBuilder(
      animation: _shake,
      child: TextFormField(
        controller: widget.controller,
        onChanged: widget.onChanged,
        readOnly: widget.readOnly,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        validator: _validate,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        minLines: widget.isPassword ? null : widget.minLines,
        maxLines: widget.isPassword
            ? 1
            : widget.maxLines ?? (widget.minLines == null ? 1 : null),
        cursorHeight: 18,
        cursorWidth: 1,
        cursorColor: Colors.black,
        style: TextStyle(
          fontSize: fontSize,
          height: lineHeight,
          fontWeight: FontWeight.w600,
          color: widget.textColor,
          fontFamily: "Urbanist",
        ),
        obscureText: _isObscure,
        decoration: InputDecoration(
          isDense: true,
          hintText: widget.hintText,
          hintStyle: TextStyle(
            fontSize: 14,
            fontFamily: "Urbanist",
            fontWeight: FontWeight.w400,
            color: Colors.grey.shade600,
          ),
          filled: true,
          fillColor: widget.fillColor,
          contentPadding:
              widget.padding ??
              EdgeInsets.symmetric(horizontal: 12, vertical: verticalPadding),
          enabledBorder: _border(Colors.grey.shade400),
          disabledBorder: _border(Colors.grey.shade400),
          focusedBorder: _border(AppColors.primary, 1.2),
          errorBorder: _border(errorColor, 1),
          focusedErrorBorder: _border(errorColor, 1.2),
          errorStyle: const TextStyle(fontSize: 0, height: 0),
          suffixIconColor: AppColors.primary,
          suffixIcon: widget.isPassword
              ? IconButton(
                  onPressed: _toggleObscure,
                  icon: Icon(
                    _isObscure
                        ? CupertinoIcons.eye_slash_fill
                        : CupertinoIcons.eye_solid,
                    size: 20,
                  ),
                )
              : widget.suffixIcon,
        ),
      ),
      builder: (context, child) {
        final t = _shake.value;
        final offset = math.sin(t * math.pi * 6) * 8 * (1 - t);
        return Transform.translate(offset: Offset(offset, 0), child: child);
      },
    );
  }

  Widget _buildErrorMessage(Color errorColor) {
    final errorText = _errorText;

    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      alignment: AlignmentDirectional.topStart,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -0.2),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: errorText == null
            ? const SizedBox.shrink()
            : Row(
                key: ValueKey(errorText),
                children: [
                  Icon(Icons.error_outline, size: 14, color: errorColor),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Text(
                      errorText,
                      style: TextStyle(
                        fontSize: 12,
                        fontFamily: "Urbanist",
                        color: errorColor,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const fontSize = 14.0;
    const lineHeight = 1.2;
    final textHeight =
        MediaQuery.textScalerOf(context).scale(fontSize) * lineHeight;
    final verticalPadding = ((widget.height - textHeight) / 2).clamp(
      0.0,
      double.infinity,
    );
    final errorColor = Theme.of(context).colorScheme.error;

    return SizedBox(
      width: widget.width ?? double.infinity,
      child: FormField<void>(
        onReset: _clearError,
        builder: (_) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildField(
              fontSize: fontSize,
              lineHeight: lineHeight,
              verticalPadding: verticalPadding,
              errorColor: errorColor,
            ),
            _buildErrorMessage(errorColor),
          ],
        ),
      ),
    );
  }
}
