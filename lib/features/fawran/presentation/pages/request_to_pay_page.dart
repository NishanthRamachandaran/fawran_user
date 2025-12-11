import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/purpose_bottom_sheet.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/subpurpose_bottom_sheet.dart';
import 'package:fawran_user/features/fawran/presentation/pages/confirm_request_page.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/blue_header.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/white_card.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/outlined_tap_field.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/outlined_amount_field.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/fees_card.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/credit_to_sheet.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/terms_checkbox.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RequestToPayPage extends StatefulWidget {
  const RequestToPayPage({super.key});

  @override
  State<RequestToPayPage> createState() => _RequestToPayPageState();
}

class _RequestToPayPageState extends State<RequestToPayPage> {
  String _requestFrom = 'Nadia Qureshi 44445678';
  String _amount = '';
  String _creditTo = '';
  String _remarks = '';
  String _purpose = '';
  String _subPurpose = '';
  bool _acceptedTerms = false;

  static const double _fee = 4.00;

  double get _amountValue => double.tryParse(_amount) ?? 0.0;
  double get _totalAmount => _amountValue + _fee;

  bool get _canSubmit =>
      _requestFrom.isNotEmpty &&
      _amountValue > 0 &&
      _creditTo.isNotEmpty &&
      _purpose.isNotEmpty &&
      _subPurpose.isNotEmpty &&
      _acceptedTerms;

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
              title: 'New Fawran Request',
              onBack: () => Navigator.pop(context),
            ),

            Expanded(
              child: WhiteCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            OutlinedTapField(
                              label: 'Request from',
                              value: _requestFrom,
                              onTap: () async {
                                final selected = await _showSimpleOptionsSheet(
                                  context,
                                  title: 'Request from',
                                  options: const [
                                    'Nadia Qureshi 44445678',
                                    'Aliya Khan 98765432',
                                  ],
                                );
                                if (selected != null) {
                                  setState(() => _requestFrom = selected);
                                }
                              },
                            ),
                            SizedBox(height: h * 0.014),

                            OutlinedAmountField(
                              label: 'Request Amount',
                              amount: _amount,
                              onChanged: (v) =>
                                  setState(() => _amount = v.trim()),
                            ),
                            SizedBox(height: h * 0.014),

                            OutlinedTapField(
                              label: 'Credit to',
                              value: _creditTo,
                              onTap: () async {
                                final v = await showCreditToSheet(context);
                                if (v != null) {
                                  setState(() => _creditTo = v);
                                }
                              },
                            ),
                            SizedBox(height: h * 0.014),

                            OutlinedTapField(
                              label: 'Remarks (Optional)',
                              value: _remarks,
                              onTap: () async {
                                final remark = await _showTextSheet(
                                  context,
                                  title: 'Remarks',
                                  initial: _remarks,
                                );
                                if (remark != null) {
                                  setState(() => _remarks = remark);
                                }
                              },
                              showArrow: false,
                            ),
                            SizedBox(height: h * 0.014),

                            OutlinedTapField(
                              label: 'Purpose of Transfer',
                              value: _purpose,
                              onTap: () async {
                                final selected = await showPurposeBottomSheet<
                                    PurposeItem>(context);
                                if (selected != null) {
                                  setState(() => _purpose = selected.title);
                                }
                              },
                            ),
                            SizedBox(height: h * 0.014),

                            OutlinedTapField(
                              label: 'Sub - Purpose of Transfer',
                              value: _subPurpose,
                              onTap: () async {
                                final selected = await showSubPurposeBottomSheet<
                                    SubpurposeModel>(context);
                                if (selected != null) {
                                  setState(() => _subPurpose = selected.title);
                                }
                              },
                            ),
                            SizedBox(height: h * 0.014),

                            FeesCard(
                              fee: _fee,
                              totalAmount: _totalAmount,
                            ),

                            SizedBox(height: h * 0.018),

                            TermsCheckbox(
                              value: _acceptedTerms,
                              onChanged: (v) =>
                                  setState(() => _acceptedTerms = v ?? false),
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: h * 0.01),

                    _buildCreateRequestButton(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateRequestButton(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return SizedBox(
      width: double.infinity,
      height: h * 0.060,
      child: ElevatedButton(
        onPressed: _canSubmit
            ? () {
                final parts = _requestFrom.split(' ');
                String alias = '';
                String fullName = _requestFrom;

                if (parts.length > 1) {
                  alias = parts.last;
                  fullName =
                      parts.sublist(0, parts.length - 1).join(' ');
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ConfirmRequestPage(
                      creditTo: _creditTo,
                      aliasType: 'Mobile Number',
                      alias: alias,
                      fullName: fullName,
                      purpose: _purpose,
                      subPurpose: _subPurpose,
                      amount: _amountValue,
                      fee: _fee,
                    ),
                  ),
                );
              }
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: DefaultColors.blue9D,
          disabledBackgroundColor: DefaultColors.blue_100,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(h * 0.015),
          ),
          elevation: 0,
        ),
        child: Text(
          'Create Request',
          style: GoogleFonts.poppins(
            fontSize: w * 0.040,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Future<String?> _showSimpleOptionsSheet(
    BuildContext context, {
    required String title,
    required List<String> options,
  }) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: DefaultColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(w * 0.04)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.fromLTRB(w * 0.05, h * 0.02, w * 0.05, h * 0.015),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: w * 0.040,
                  fontWeight: FontWeight.w600,
                  color: DefaultColors.black24,
                ),
              ),
              SizedBox(height: h * 0.01),
              ...options.map(
                (opt) => ListTile(
                  title: Text(
                    opt,
                    style: GoogleFonts.poppins(
                      fontSize: w * 0.035,
                      color: DefaultColors.black24,
                    ),
                  ),
                  onTap: () => Navigator.pop<String>(context, opt),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<String?> _showTextSheet(
    BuildContext context, {
    required String title,
    required String initial,
  }) {
    final controller = TextEditingController(text: initial);
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: DefaultColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(w * 0.04)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.fromLTRB(w * 0.05, h * 0.02, w * 0.05, h * 0.015),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: w * 0.040,
                  fontWeight: FontWeight.w600,
                  color: DefaultColors.black24,
                ),
              ),
              SizedBox(height: h * 0.01),
              TextField(
                controller: controller,
                maxLines: 3,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(w * 0.02),
                  ),
                  hintText: 'Enter remarks',
                ),
              ),
              SizedBox(height: h * 0.02),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.pop<String>(
                      context, controller.text.trim()),
                  child: Text(
                    'Done',
                    style: GoogleFonts.poppins(
                      fontSize: w * 0.036,
                      color: DefaultColors.blue9D,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}