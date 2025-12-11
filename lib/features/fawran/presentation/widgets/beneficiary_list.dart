import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:fawran_user/features/fawran/presentation/controller/beneficiary_providers.dart';

import 'package:fawran_user/features/fawran/presentation/widgets/benificiery_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class BeneficiaryList extends ConsumerWidget {
  const BeneficiaryList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;
    
    final list = ref.watch(beneficiariesSearchProvider);

    final titleStyle = GoogleFonts.poppins(
      fontSize: w * 0.040,
      fontWeight: FontWeight.w600,
      color: DefaultColors.black,
    );

    final subtitleStyle = GoogleFonts.poppins(
      fontSize: w * 0.032,
      color: DefaultColors.gray82,
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(w * 0.06),
      child: Container(
        decoration: BoxDecoration(
          color: DefaultColors.white,
          borderRadius: BorderRadius.circular(w * 0.06),
          border: Border.all(color: DefaultColors.grayE6),
        ),
        child: ListView.separated(
          padding: EdgeInsets.zero,
          itemCount: list.length,
          separatorBuilder: (_, __) =>
              const Divider(height: 1, color: DefaultColors.grayE6),
          itemBuilder: (_, index) {
            final BeneficiaryModel b = list[index];

            final double avatarRadius = h * 0.030;

            Widget avatar;
            
            final initials = (b.initials ??
                    b.name
                        .trim()
                        .split(' ')
                        .map((e) => e[0])
                        .take(2)
                        .join())
                .toUpperCase();

            if (b.avatarType == 'photo' && b.avatarAsset != null) {
              avatar = CircleAvatar(
                radius: avatarRadius,
                backgroundImage: AssetImage(b.avatarAsset!),
              );
            } else {
              avatar = CircleAvatar(
                radius: avatarRadius,
                backgroundColor: const Color(0xFF0054B3),
                child: Text(
                  initials,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: h * 0.016,
                  ),
                ),
              );
            }

            final corpBadge = b.isCorp
                ? Positioned(
                    top: -avatarRadius * 0.1,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: w * 0.03,
                        vertical: h * 0.004,
                      ),
                      decoration: BoxDecoration(
                        color: DefaultColors.blue9D,
                        borderRadius: BorderRadius.circular(w * 0.05),
                      ),
                      child: Text(
                        'CORP',
                        style: GoogleFonts.poppins(
                          fontSize: w * 0.028,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink();

            final starBadge = b.hasStar
                ? Positioned(
                    bottom: -avatarRadius * 0.1,
                    child: Icon(
                      Icons.star,
                      size: avatarRadius * 1.1,
                      color: Colors.amber,
                    ),
                  )
                : const SizedBox.shrink();

            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: w * 0.03,
                vertical: h * 0.016,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: avatarRadius * 2 + w * 0.01,
                    height: avatarRadius * 2 + avatarRadius,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        corpBadge,
                        avatar,
                        starBadge,
                      ],
                    ),
                  ),

                  SizedBox(width: w * 0.03),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(b.name, style: titleStyle),
                        SizedBox(height: h * 0.004),
                        Text(b.reference, style: subtitleStyle),
                        SizedBox(height: h * 0.004),
                        Text(b.bank, style: subtitleStyle),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}