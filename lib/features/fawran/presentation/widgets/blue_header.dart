import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BlueHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onBack;
  final bool showBackButton;

  const BlueHeader({
    super.key,
    required this.title,
    this.onBack,
    this.showBackButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        w * 0.04,
        h * 0.022,
        w * 0.04,
        h * 0.026,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF106EB2), Color(0xFF4197CB)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(h * 0.03),
        ),
      ),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: Icon(
                Icons.arrow_back_ios_new,
                size: w * 0.045,
                color: Colors.white,
              ),
              onPressed: onBack ?? () => Navigator.pop(context),
            ),
          if (showBackButton) SizedBox(width: w * 0.02),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: w * 0.045,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}