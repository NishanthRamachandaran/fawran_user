import 'package:fawran_user/features/fawran/presentation/widgets/benificiery_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class SearchNotifier<T> extends StateNotifier<List<T>> {
  final List<T> _original;
  final String Function(T) toSearchable;

  SearchNotifier(this._original, this.toSearchable) : super(_original);

  void search(String q) {
    if (q.trim().isEmpty) {
      state = _original;
      return;
    }
    final low = q.toLowerCase();
    state = _original
        .where((e) => toSearchable(e).toLowerCase().contains(low))
        .toList();
  }
}

final beneficiariesProvider = Provider<List<BeneficiaryModel>>((ref) => [
      BeneficiaryModel(
        id: 'b1',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Dukhan Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
      ),
      BeneficiaryModel(
        id: 'b2',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Dukhan Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
      ),
      BeneficiaryModel(
        id: 'b3',
        name: 'ABC Ltd.',
        reference: 'A173929047328479294788929',
        bank: 'Doha Bank',
        avatarType: 'initials',
        initials: 'AB',
        hasStar: true,
      ),
      BeneficiaryModel(
        id: 'b4',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Dukhan Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
        isCorp: true,
      ),
      BeneficiaryModel(
        id: 'b5',
        name: 'Aliya Khan',
        reference: '4492037',
        bank: 'Doha Bank',
        avatarType: 'photo',
        avatarAsset: 'assets/images/sara.png',
        isCorp: true,
      ),
      BeneficiaryModel(
        id: 'b6',
        name: 'ABC Ltd.',
        reference: 'A173929047328479294788929',
        bank: 'Doha Bank',
        avatarType: 'initials',
        initials: 'AB',
        hasStar: true,
      ),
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