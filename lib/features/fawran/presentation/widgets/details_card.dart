import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailsCard extends StatelessWidget {
  final String creditTo;
  final String aliasType;
  final String alias;
  final String fullName;
  final String purpose;
  final String subPurpose;
  final double amount;
  final double fee;

  const DetailsCard({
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

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: DefaultColors.whiteFA,
        borderRadius: BorderRadius.circular(w * 0.04),
        border: Border.all(
          color: DefaultColors.grayE6,
          width: 1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _DetailRow(
            label: 'Credit to',
            value: creditTo,
            h: h,
            w: w,
          ),
          const _DividerLine(),

          _DetailRow(
            label: 'Beneficiary Alias Type',
            value: aliasType,
            h: h,
            w: w,
          ),
          const _DividerLine(),

          _DetailRow(
            label: 'Beneficiary alias',
            value: alias,
            h: h,
            w: w,
          ),
          const _DividerLine(),

          _DetailRow(
            label: 'Beneficiary full name',
            value: fullName,
            h: h,
            w: w,
          ),
          const _DividerLine(),

          _DetailRow(
            label: 'Purpose of Transfer',
            value: purpose,
            h: h,
            w: w,
          ),
          const _DividerLine(),

          _DetailRow(
            label: 'Sub Purpose of Transfer',
            value: subPurpose,
            h: h,
            w: w,
          ),
          const _DividerLine(),

          _DetailRow(
            label: 'Amount',
            value: '${amount.toStringAsFixed(2)} QAR',
            h: h,
            w: w,
          ),
          const _DividerLine(),

          _DetailRow(
            label: 'Fees',
            value: '${fee.toStringAsFixed(2)} QAR',
            h: h,
            w: w,
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final double w;
  final double h;

  const _DetailRow({
    required this.label,
    required this.value,
    required this.w,
    required this.h,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.030,
        vertical: h * 0.015,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: w * 0.028,
                color: DefaultColors.gray7D,
              ),
            ),
          ),
          SizedBox(width: w * 0.02),
          Flexible(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: Text(
                value,
                textAlign: TextAlign.right,
                style: GoogleFonts.poppins(
                  fontSize: w * 0.028,
                  fontWeight: FontWeight.w500,
                  color: DefaultColors.black24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 1,
      color: DefaultColors.grayE6,
    );
  }
}