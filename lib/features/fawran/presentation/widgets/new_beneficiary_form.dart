import 'package:fawran_user/features/fawran/constants/colors.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/input_box.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NewBeneficiaryForm extends StatefulWidget {
  const NewBeneficiaryForm({super.key});

  @override
  State<NewBeneficiaryForm> createState() => _NewBeneficiaryFormState();
}

class _NewBeneficiaryFormState extends State<NewBeneficiaryForm> {
  final numberCtrl = TextEditingController(text: '+974 - 8391874');
  final beneficiaryNameCtrl = TextEditingController(text: 'Md. Ahtiyat');
  final bankNameCtrl = TextEditingController(text: 'Doha bank');
  final nickNameCtrl = TextEditingController();
  bool saveAlias = false;

  @override
  void dispose() {
    numberCtrl.dispose();
    beneficiaryNameCtrl.dispose();
    bankNameCtrl.dispose();
    nickNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final w = mq.size.width;
    final h = mq.size.height;

    final labelStyle = GoogleFonts.poppins(
      fontSize: w * 0.032,
      color: DefaultColors.gray7D,
      fontWeight: FontWeight.w500,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Number/IBAN/Name', style: labelStyle),
                SizedBox(height: h * 0.006),
                InputBox(
                  controller: numberCtrl,
                  hint: '+974 - 8391874',
                  prefix: Container(
                    width: h * 0.040,
                    height: h * 0.040,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF7D0044),
                    ),
                  ),
                  suffixIcon: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: w * 0.05,
                  ),
                ),
                SizedBox(height: h * 0.016),

                Text('Beneficiary Name', style: labelStyle),
                SizedBox(height: h * 0.006),
                InputBox(
                  controller: beneficiaryNameCtrl,
                  hint: 'Md. Ahtiyat',
                  suffixIcon: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: w * 0.05,
                  ),
                ),
                SizedBox(height: h * 0.016),

                Text('Bank Name', style: labelStyle),
                SizedBox(height: h * 0.006),
                InputBox(
                  controller: bankNameCtrl,
                  hint: 'Doha bank',
                  suffixIcon: Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: w * 0.05,
                  ),
                ),
                SizedBox(height: h * 0.018),

                Row(
                  children: [
                    Checkbox(
                      value: saveAlias,
                      activeColor: DefaultColors.blue9D,
                      onChanged: (v) => setState(() => saveAlias = v ?? false),
                    ),
                    Text(
                      'Save Alias',
                      style: labelStyle,
                    )
                  ],
                ),
                SizedBox(height: h * 0.01),

                Text('Give a nickname', style: labelStyle),
                SizedBox(height: h * 0.006),
                InputBox(
                  controller: nickNameCtrl,
                  hint: 'Give a nickname',
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: h * 0.016),
        SizedBox(
          width: double.infinity,
          height: h * 0.060,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: DefaultColors.blue9D,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(h * 0.015),
              ),
              elevation: 0,
            ),
            onPressed: () {},
            child: Text(
              'Next',
              style: GoogleFonts.poppins(
                fontSize: w * 0.040,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}