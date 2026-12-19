import 'package:flutter/material.dart';
import 'package:wishbin/shared/custom_ink_well.dart';
import 'package:flutter/services.dart';
import 'package:wishbin/core/constants/app_colors.dart';

class OtpWidget extends StatefulWidget {
  final int length;
  final Function(String) onCompleted;

  const OtpWidget({super.key, this.length = 6, required this.onCompleted});

  @override
  State<OtpWidget> createState() => _OtpWidgetState();
}

class _OtpWidgetState extends State<OtpWidget> {
  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();

  String otp = '';

  @override
  void initState() {
    super.initState();

    controller.addListener(() {
      setState(() {
        otp = controller.text;
      });

      if (otp.length == widget.length) {
        widget.onCompleted(otp);
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomInkWell(
      onTap: () => focusNode.requestFocus(),
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 52,
        child: Stack(
          children: [
            TextField(
              controller: controller,
              focusNode: focusNode,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.oneTimeCode],
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(widget.length),
              ],
              showCursor: false,
              style: const TextStyle(color: Colors.transparent, fontSize: 1),
              decoration: const InputDecoration(
                border: InputBorder.none,
                counterText: '',
              ),
              maxLength: widget.length,
            ),

            IgnorePointer(
              child: Row(
                children: List.generate(widget.length, (index) {
                  final isFilled = index < otp.length;
                  final isActive = index == otp.length;

                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isActive
                              ? AppColors.primary
                              : Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        isFilled ? otp[index] : '',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
