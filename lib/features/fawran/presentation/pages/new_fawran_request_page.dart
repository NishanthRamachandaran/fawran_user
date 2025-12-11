import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:fawran_user/features/fawran/presentation/controller/beneficiary_providers.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/beneficiary_action_sheet.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/beneficiary_list.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/beneficiary_search_field.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/new_beneficiary_form.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/blue_header.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/white_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class NewFawranRequestPage extends ConsumerStatefulWidget {
  const NewFawranRequestPage({super.key});

  @override
  ConsumerState<NewFawranRequestPage> createState() =>
      _NewFawranRequestPageState();
}

class _NewFawranRequestPageState extends ConsumerState<NewFawranRequestPage> {
  String active = 'existing';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      BeneficiaryActionSheet.show(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF106EB2), Color(0xFF4197CB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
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
                      Text(
                        'Beneficiary Alias',
                        style: GoogleFonts.poppins(
                          fontSize: w * 0.036,
                          color: DefaultColors.gray7D,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: h * 0.014),

                      _buildTabs(context),

                      SizedBox(height: h * 0.018),

                      if (active == 'existing') ...[
                        BeneficiarySearchField(
                          onSearch: (q) => ref
                              .read(beneficiariesSearchProvider.notifier)
                              .search(q),
                        ),
                        SizedBox(height: h * 0.018),
                        const Expanded(child: BeneficiaryList()),
                      ] else ...[
                        const Expanded(child: NewBeneficiaryForm()),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabs(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => active = 'existing'),
            child: Container(
              height: h * 0.05,
              decoration: BoxDecoration(
                color: active == 'existing'
                    ? DefaultColors.blue_300
                    : DefaultColors.blue_100,
                borderRadius: BorderRadius.circular(h * 0.025),
              ),
              alignment: Alignment.center,
              child: Text(
                'Existing',
                style: GoogleFonts.poppins(
                  fontSize: w * 0.036,
                  fontWeight: FontWeight.w600,
                  color: active == 'existing'
                      ? Colors.white
                      : DefaultColors.blue9D,
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: w * 0.03),
        Expanded(
          child: GestureDetector(
            onTap: () => setState(() => active = 'new'),
            child: Container(
              height: h * 0.05,
              decoration: BoxDecoration(
                color: active == 'new'
                    ? DefaultColors.blue_300
                    : DefaultColors.blue_100,
                borderRadius: BorderRadius.circular(h * 0.025),
              ),
              alignment: Alignment.center,
              child: Text(
                'New',
                style: GoogleFonts.poppins(
                  fontSize: w * 0.036,
                  fontWeight: FontWeight.w600,
                  color: active == 'new'
                      ? Colors.white
                      : DefaultColors.blue9D,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}