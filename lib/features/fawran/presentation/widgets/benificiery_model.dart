class BeneficiaryModel {
  final String id;
  final String name;
  final String reference;
  final String bank;
  final String avatarType;
  final String? avatarAsset;
  final String? initials;
  final bool hasStar;
  final bool isCorp;

  BeneficiaryModel({
    required this.id,
    required this.name,
    required this.reference,
    required this.bank,
    this.avatarType = 'photo',
    this.avatarAsset,
    this.initials,
    this.hasStar = false,
    this.isCorp = false,
  });
}