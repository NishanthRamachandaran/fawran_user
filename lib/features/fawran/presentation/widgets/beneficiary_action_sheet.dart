import 'package:fawran_user/features/fawran/presentation/pages/request_to_pay_page.dart';
import 'package:flutter/material.dart';
import 'package:fawran_user/features/fawran/constants/colors.dart';

class BeneficiaryActionSheet {
  static void show(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: DefaultColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(height * 0.025),
        ),
      ),
      builder: (context) {
        return SafeArea(
          top: false,
          child: FractionallySizedBox(
            heightFactor: 0.6,
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  vertical: height * 0.02,
                  horizontal: width * 0.05,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: width * 0.12,
                        height: height * 0.006,
                        decoration: BoxDecoration(
                          color: DefaultColors.grayCA,
                          borderRadius: BorderRadius.circular(height * 0.01),
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.03),

                    Text(
                      "Select an action",
                      style: TextStyle(
                        fontSize: width * 0.05,
                        fontWeight: FontWeight.w700,
                        color: DefaultColors.black24,
                      ),
                    ),

                    SizedBox(height: height * 0.025),

                    _actionItem(
                      context,
                      Icons.swap_horiz,
                      "Transfer",
                      "Transfer instantly with Fawran",
                      () {},
                    ),
                    _divider(context),

                    _actionItem(
                      context,
                      Icons.request_page_outlined,
                      "Request to pay",
                      "Request money from this Beneficiary",
                      () {
                        Navigator.pop(context);
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const RequestToPayPage(),
                          ),
                        );
                      },
                    ),

                    _divider(context),

                    _actionItem(
                      context,
                      Icons.visibility_outlined,
                      "View",
                      "View Details",
                      () {},
                    ),
                    _divider(context),

                    _actionItem(
                      context,
                      Icons.delete_outline,
                      "Delete",
                      "Remove Beneficiary",
                      () {},
                    ),
                    _divider(context),

                    _actionItem(
                      context,
                      Icons.star_border,
                      "Favourite",
                      "Add as a favourite",
                      () {},
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  static Widget _actionItem(
    BuildContext context,
    IconData icon,
    String title,
    String sub,
    VoidCallback onTap,
  ) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: height * 0.015),
        child: Row(
          children: [
            Container(
              width: width * 0.1,
              height: width * 0.1,
              decoration: BoxDecoration(
                color: DefaultColors.blue_150_db.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: DefaultColors.blue_150_db,
                size: width * 0.05,
              ),
            ),

            SizedBox(width: width * 0.04),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: DefaultColors.black,
                    ),
                  ),
                  SizedBox(height: height * 0.005),
                  Text(
                    sub,
                    style: TextStyle(
                      fontSize: width * 0.033,
                      color: DefaultColors.gray71,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _divider(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Container(
      height: 1,
      margin: EdgeInsets.symmetric(vertical: height * 0.01),
      color: DefaultColors.grayE6,
    );
  }
}