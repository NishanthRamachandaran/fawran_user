import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class SuccessDetailsCard extends StatelessWidget {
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
  final double totalAmount;
  final String remarks;

  const SuccessDetailsCard({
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
    required this.totalAmount,
    required this.remarks,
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
        border: Border.all(color: DefaultColors.grayE6),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SuccessDetailRow(
            label: 'Reference Number',
            value: referenceNumber,
            showCopy: true,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Credit to',
            value: creditTo,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Beneficiary Alias Type',
            value: aliasType,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Beneficiary alias',
            value: alias,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Beneficiary full name',
            value: fullName,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Beneficiary bank name',
            value: bankName,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Purpose of Transfer',
            value: purpose,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Sub - Purpose of Transfer',
            value: subPurpose,
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Amount',
            value: '${amount.toStringAsFixed(2)} QAR',
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Fees',
            value: '${fee.toStringAsFixed(2)} QAR',
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Total Amount',
            value: '${totalAmount.toStringAsFixed(2)} QAR',
            w: w,
            h: h,
          ),
          const _InnerDivider(),
          _SuccessDetailRow(
            label: 'Remarks',
            value: remarks,
            w: w,
            h: h,
          ),
        ],
      ),
    );
  }
}

class _SuccessDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showCopy;
  final double w;
  final double h;

  const _SuccessDetailRow({
    required this.label,
    required this.value,
    this.showCopy = false,
    required this.w,
    required this.h,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: w * 0.030,
        vertical: h * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Flexible(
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
                if (showCopy) ...[
                  SizedBox(width: w * 0.02),
                  InkWell(
                    onTap: () {
                      Clipboard.setData(ClipboardData(text: value));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Copied to clipboard!',
                            style: GoogleFonts.poppins(),
                          ),
                          duration: const Duration(seconds: 2),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    },
                    child: Icon(
                      Icons.copy,
                      size: w * 0.04,
                      color: DefaultColors.blue9D,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InnerDivider extends StatelessWidget {
  const _InnerDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 1,
      color: DefaultColors.grayE6,
    );
  }
}