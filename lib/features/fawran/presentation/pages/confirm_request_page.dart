import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:fawran_user/features/fawran/presentation/pages/fawran_request_success_page.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/blue_header.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/white_card.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/details_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConfirmRequestPage extends StatelessWidget {
  final String creditTo;
  final String aliasType;
  final String alias;
  final String fullName;
  final String purpose;
  final String subPurpose;
  final double amount;
  final double fee;

  const ConfirmRequestPage({
    super.key,
    required this.creditTo,
    required this.aliasType,
    required this.alias,
    required this.fullName,
    required this.purpose,
    required this.subPurpose,
    required this.amount,
    required this.fee,
  });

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
            BlueHeader(
              title: 'Confirm Request',
              onBack: () => Navigator.pop(context),
            ),

            Expanded(
              child: WhiteCard(
                child: Column(
                  children: [
                    Text(
                      'Please confirm the details',
                      style: GoogleFonts.poppins(
                        fontSize: w * 0.040,
                        fontWeight: FontWeight.w600,
                        color: DefaultColors.black24,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: h * 0.018),

                    DetailsCard(
                      creditTo: creditTo,
                      aliasType: aliasType,
                      alias: alias,
                      fullName: fullName,
                      purpose: purpose,
                      subPurpose: subPurpose,
                      amount: amount,
                      fee: fee,
                    ),

                    Spacer(),

                    _buildConfirmButton(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConfirmButton(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return SizedBox(
      width: double.infinity,
      height: h * 0.060,
      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => FawranRequestSuccessPage(
                referenceNumber: 'ABCDE12345',
                creditTo: creditTo,
                aliasType: aliasType,
                alias: alias,
                fullName: fullName,
                bankName: 'Qatar Islamic Bank',
                purpose: purpose,
                subPurpose: subPurpose,
                amount: amount,
                fee: fee,
                remarks: 'New request',
                createdAt: DateTime.now(),
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: DefaultColors.blue9D,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(h * 0.015),
          ),
          elevation: 0,
        ),
        child: Text(
          'Confirm and Create Request',
          style: GoogleFonts.poppins(
            fontSize: w * 0.040,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}