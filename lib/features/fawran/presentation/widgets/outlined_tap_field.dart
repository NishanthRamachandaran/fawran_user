import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OutlinedTapField extends StatelessWidget {
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool showArrow;

  const OutlinedTapField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;
    final hasValue = value.isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: InputDecorator(
        isEmpty: !hasValue,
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
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                hasValue ? value : '',
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: w * 0.034,
                  color: hasValue ? DefaultColors.black : DefaultColors.gray82,
                ),
              ),
            ),
            if (showArrow)
              Icon(
                Icons.keyboard_arrow_down,
                size: w * 0.06,
                color: DefaultColors.gray82,
              ),
          ],
        ),
      ),
    );
  }
}