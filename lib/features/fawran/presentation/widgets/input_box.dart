import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InputBox extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final Widget? prefix;
  final Widget? suffixIcon;

  const InputBox({
    super.key,
    required this.controller,
    required this.hint,
    this.prefix,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Container(
      height: h * 0.060,
      decoration: BoxDecoration(
        color: DefaultColors.whiteFA,
        borderRadius: BorderRadius.circular(h * 0.015),
        border: Border.all(color: DefaultColors.grayE6),
      ),
      padding: EdgeInsets.symmetric(horizontal: w * 0.030),
      child: Row(
        children: [
          if (prefix != null) ...[
            prefix!,
            SizedBox(width: w * 0.02),
          ],
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hint,
                hintStyle: GoogleFonts.poppins(
                  fontSize: w * 0.034,
                  color: DefaultColors.gray82,
                ),
                contentPadding: EdgeInsets.zero,
                isDense: true,
              ),
              style: GoogleFonts.poppins(
                fontSize: w * 0.034,
                color: DefaultColors.black,
              ),
            ),
          ),
          if (suffixIcon != null) ...[
            SizedBox(width: w * 0.02),
            suffixIcon!,
          ],
        ],
      ),
    );
  }
}