import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OutlinedAmountField extends StatelessWidget {
  final String label;
  final String amount;
  final ValueChanged<String> onChanged;

  const OutlinedAmountField({
    super.key,
    required this.label,
    required this.amount,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return TextField(
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: onChanged,
      style: GoogleFonts.poppins(
        fontSize: w * 0.034,
        color: DefaultColors.black,
      ),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle: GoogleFonts.poppins(
          fontSize: w * 0.032,
          color: DefaultColors.gray7D,
        ),
        filled: true,
        fillColor: DefaultColors.whiteFA,
        contentPadding: EdgeInsets.symmetric(
          horizontal: w * 0.035,
          vertical: h * 0.016,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(h * 0.02),
          borderSide: const BorderSide(color: DefaultColors.grayE6),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(h * 0.02),
          borderSide: const BorderSide(color: DefaultColors.grayE6),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(h * 0.02),
          borderSide: const BorderSide(color: DefaultColors.grayE6),
        ),
        suffixIcon: Padding(
          padding: EdgeInsets.only(right: w * 0.02),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: w * 0.025,
              vertical: h * 0.004,
            ),
            decoration: BoxDecoration(
              color: DefaultColors.gray0F,
              borderRadius: BorderRadius.circular(h * 0.05),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: h * 0.022,
                  height: h * 0.022,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF7D0044),
                  ),
                ),
                SizedBox(width: w * 0.014),
                Text(
                  'QAR',
                  style: GoogleFonts.poppins(
                    fontSize: w * 0.030,
                    fontWeight: FontWeight.w600,
                    color: DefaultColors.black,
                  ),
                ),
              ],
            ),
          ),
        ),
        suffixIconConstraints: BoxConstraints(
          minWidth: w * 0.15,
          minHeight: h * 0.03,
        ),
      ),
    );
  }
}