import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BeneficiarySearchField extends StatelessWidget {
  final ValueChanged<String> onSearch;

  const BeneficiarySearchField({
    super.key,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Container(
      width: double.infinity,
      height: h * 0.055,
      decoration: BoxDecoration(
        color: DefaultColors.whiteFA,
        borderRadius: BorderRadius.circular(h * 0.04),
        border: Border.all(color: DefaultColors.grayE6),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          TextField(
            onChanged: onSearch,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: w * 0.038,
              color: DefaultColors.black24,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "Type to Search",
              hintStyle: GoogleFonts.poppins(
                fontSize: w * 0.038,
                color: DefaultColors.gray82,
              ),
              contentPadding: EdgeInsets.zero,
            ),
          ),
          Positioned(
            left: w * 0.18,
            child: Icon(
              Icons.search,
              size: w * 0.045,
              color: DefaultColors.blue9D,
            ),
          ),
        ],
      ),
    );
  }
}