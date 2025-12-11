import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

Future<String?> showCreditToSheet(BuildContext context) async {
  final mq = MediaQuery.of(context);
  final w = mq.size.width;
  final h = mq.size.height;

  final accounts = [
    {
      'title': 'QA77BRWA00000000000100000780288',
      'subtitle': 'Savings Accounts xxxx2088',
    },
    {
      'title': '66046138',
      'subtitle': 'Savings Accounts xxxx2088',
    },
    {
      'title': 'QA90BRWA00000000002000000326380',
      'subtitle': 'Thara\'a Savings xxxx2088',
    },
  ];

  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: DefaultColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(w * 0.05)),
    ),
    builder: (_) {
      return SafeArea(
        top: false,
        child: FractionallySizedBox(
          heightFactor: 0.6,
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              w * 0.06,
              h * 0.02,
              w * 0.06,
              h * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: w * 0.18,
                    height: h * 0.006,
                    decoration: BoxDecoration(
                      color: DefaultColors.grayE6,
                      borderRadius: BorderRadius.circular(h * 0.03),
                    ),
                  ),
                ),
                SizedBox(height: h * 0.02),
                Text(
                  'Credit to',
                  style: GoogleFonts.poppins(
                    fontSize: w * 0.045,
                    fontWeight: FontWeight.w600,
                    color: DefaultColors.black24,
                  ),
                ),
                SizedBox(height: h * 0.006),
                Text(
                  "Choose the alias you'd like to Credit",
                  style: GoogleFonts.poppins(
                    fontSize: w * 0.032,
                    color: DefaultColors.gray82,
                  ),
                ),
                SizedBox(height: h * 0.02),
                Expanded(
                  child: ListView.separated(
                    itemCount: accounts.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, color: DefaultColors.grayE6),
                    itemBuilder: (ctx, index) {
                      final item = accounts[index];
                      return InkWell(
                        onTap: () => Navigator.pop<String>(
                          context,
                          item['title'] as String,
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: h * 0.012,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['title'] as String,
                                style: GoogleFonts.poppins(
                                  fontSize: w * 0.035,
                                  fontWeight: FontWeight.w600,
                                  color: DefaultColors.black24,
                                ),
                              ),
                              SizedBox(height: h * 0.004),
                              Text(
                                item['subtitle'] as String,
                                style: GoogleFonts.poppins(
                                  fontSize: w * 0.032,
                                  color: DefaultColors.gray82,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}