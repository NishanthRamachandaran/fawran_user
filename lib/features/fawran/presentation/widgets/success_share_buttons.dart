import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SuccessShareButtons extends StatelessWidget {
  final double w;
  final double h;

  const SuccessShareButtons({
    super.key,
    required this.w,
    required this.h,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: w * 0.02),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextButton.icon(
            onPressed: () {
              // TODO: implement Share as PDF
            },
            icon: Icon(
              Icons.share,
              size: w * 0.05,
              color: DefaultColors.blue9D,
            ),
            label: Text(
              'Share as PDF',
              style: GoogleFonts.poppins(
                fontSize: w * 0.036,
                fontWeight: FontWeight.w500,
                color: DefaultColors.blue9D,
              ),
            ),
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(
                vertical: h * 0.008,
                horizontal: w * 0.03,
              ),
              foregroundColor: DefaultColors.blue9D,
            ),
          ),

          SizedBox(width: w * 0.06),

          TextButton.icon(
            onPressed: () {
              // TODO: implement Share as image
            },
            icon: Icon(
              Icons.image,
              size: w * 0.05,
              color: DefaultColors.blue9D,
            ),
            label: Text(
              'Share as image',
              style: GoogleFonts.poppins(
                fontSize: w * 0.036,
                fontWeight: FontWeight.w500,
                color: DefaultColors.blue9D,
              ),
            ),
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(
                vertical: h * 0.008,
                horizontal: w * 0.03,
              ),
              foregroundColor: DefaultColors.blue9D,
            ),
          ),
        ],
      ),
    );
  }
}