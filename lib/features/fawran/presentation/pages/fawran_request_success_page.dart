import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/blue_header.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/success_details_card.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/success_share_buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class FawranRequestSuccessPage extends StatelessWidget {
  final String referenceNumber;
  final String creditTo;
  final String aliasType;
  final String alias;
  final String fullName;
  final String bankName;
  final String purpose;
  final String subPurpose;
  final double amount;
  final double fee;
  final String remarks;
  final DateTime createdAt;

  const FawranRequestSuccessPage({
    super.key,
    required this.referenceNumber,
    required this.creditTo,
    required this.aliasType,
    required this.alias,
    required this.fullName,
    required this.bankName,
    required this.purpose,
    required this.subPurpose,
    required this.amount,
    required this.fee,
    required this.remarks,
    required this.createdAt,
  });

  double get totalAmount => amount + fee;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Scaffold(
      backgroundColor: DefaultColors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: h * 0.02),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: w * 0.03, vertical: h * 0.01),
                child: Column(
                  children: [
                    Icon(
                      Icons.check_circle_rounded,
                      size: w * 0.10,
                      color: DefaultColors.blue9D,
                    ),
                    SizedBox(height: h * 0.012),
                    Text(
                      'Fawran Transfer Request\nsuccessfully created!',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: w * 0.040,
                        fontWeight: FontWeight.w600,
                        color: DefaultColors.black24,
                      ),
                    ),
                    SizedBox(height: h * 0.004),
                    Text(
                      _formatDateTime(createdAt),
                      style: GoogleFonts.poppins(
                        fontSize: w * 0.030,
                        color: DefaultColors.gray7D,
                      ),
                    ),
                    SizedBox(height: h * 0.018),

                    SuccessDetailsCard(
                      referenceNumber: referenceNumber,
                      creditTo: creditTo,
                      aliasType: aliasType,
                      alias: alias,
                      fullName: fullName,
                      bankName: bankName,
                      purpose: purpose,
                      subPurpose: subPurpose,
                      amount: amount,
                      fee: fee,
                      totalAmount: totalAmount,
                      remarks: remarks,
                    ),

                    SizedBox(height: h * 0.018),

                    SuccessShareButtons(w: w, h: h),

                    SizedBox(height: h * 0.018),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.fromLTRB(w * 0.04, h * 0.01, w * 0.04, h * 0.02),
              child: SizedBox(
                width: double.infinity,
                height: h * 0.060,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DefaultColors.blue9D,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(h * 0.015),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Close',
                    style: GoogleFonts.poppins(
                      fontSize: w * 0.036,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dt) {
    final day = dt.day.toString().padLeft(2, '0');
    final year = dt.year.toString();
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    final monthName = months[dt.month - 1];

    int hour = dt.hour;
    final minute = dt.minute.toString().padLeft(2, '0');
    final isPm = hour >= 12;
    if (hour == 0) {
      hour = 12;
    } else if (hour > 12) {
      hour -= 12;
    }
    final suffix = isPm ? 'PM' : 'AM';

    return '$day $monthName $year - ${hour.toString().padLeft(2, '0')}:$minute$suffix';
  }
}