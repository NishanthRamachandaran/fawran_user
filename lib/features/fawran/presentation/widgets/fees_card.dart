import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FeesCard extends StatelessWidget {
  final double fee;
  final double totalAmount;

  const FeesCard({
    super.key,
    required this.fee,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.04,
        vertical: h * 0.018,
      ),
      decoration: BoxDecoration(
        color: DefaultColors.gray0F,
        borderRadius: BorderRadius.circular(w * 0.04),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Fees',
            style: GoogleFonts.poppins(
              fontSize: w * 0.032,
              color: DefaultColors.black,
            ),
          ),
          SizedBox(height: h * 0.004),
          Text(
            '${fee.toStringAsFixed(2)} QAR',
            style: GoogleFonts.poppins(
              fontSize: w * 0.038,
              fontWeight: FontWeight.w600,
              color: DefaultColors.black,
            ),
          ),
          SizedBox(height: h * 0.016),
          Text(
            'Total Amount',
            style: GoogleFonts.poppins(
              fontSize: w * 0.032,
              color: DefaultColors.black,
            ),
          ),
          SizedBox(height: h * 0.004),
          Text(
            '${totalAmount.toStringAsFixed(2)} QAR',
            style: GoogleFonts.poppins(
              fontSize: w * 0.038,
              fontWeight: FontWeight.w600,
              color: DefaultColors.black,
            ),
          ),
        ],
      ),
    );
  }
}