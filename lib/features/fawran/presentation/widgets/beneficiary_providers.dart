import 'package:fawran_user/features/fawran/presentation/controller/beneficiary_providers.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/benificiery_model.dart';
import 'package:fawran_user/features/fawran/presentation/widgets/purpose_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';




final beneficiariesProvider = Provider<List<BeneficiaryModel>>((ref) => [
      // 1 – Aliya, normal
      BeneficiaryModel(
        id: 'b1',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Dukhan Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
      ),

      // 2 – Aliya, normal
      BeneficiaryModel(
        id: 'b2',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Dukhan Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
      ),

      // 3 – ABC Ltd. (AB + star)
      BeneficiaryModel(
        id: 'b3',
        name: 'ABC Ltd.',
        reference: 'A173929047328479294788929',
        bank: 'Doha Bank',
        avatarType: 'initials',
        initials: 'AB',
        hasStar: true,
      ),

      // 4 – Aliya with CORP (no star)
      BeneficiaryModel(
        id: 'b4',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Dukhan Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
        isCorp: true,
      ),

      // 5 – Aliya with CORP (no star)
      BeneficiaryModel(
        id: 'b5',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Doha Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
        isCorp: true,
      ),

      // 6 – ABC Ltd. again (AB + star)
      BeneficiaryModel(
        id: 'b6',
        name: 'ABC Ltd.',
        reference: 'A173929047328479294788929',
        bank: 'Doha Bank',
        avatarType: 'initials',
        initials: 'AB',
        hasStar: true,
      ),

      // 7 – Rami Jaber (YM + star)
      BeneficiaryModel(
        id: 'b7',
        name: 'Rami Jaber',
        reference: '4492037',
        bank: 'Masraf Al Rayan',
        avatarType: 'initials',
        initials: 'YM',
        hasStar: true,
      ),
    ]);

final beneficiariesSearchProvider =
    StateNotifierProvider<SearchNotifier<BeneficiaryModel>, List<BeneficiaryModel>>(
        (ref) {
  final list = ref.read(beneficiariesProvider);
  return SearchNotifier<BeneficiaryModel>(
    list,
    (b) => '${b.name} ${b.reference} ${b.bank}',
  );
});
