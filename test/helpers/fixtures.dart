import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/features/account/domain/entities/user.dart';
import 'package:uae_topup/features/beneficiaries/domain/entities/beneficiary.dart';
import 'package:uae_topup/features/top_up/domain/entities/top_up_receipt.dart';
import 'package:uae_topup/features/top_up/domain/entities/top_up_transaction.dart';

User buildUser({
  int balanceAed = 1000,
  bool isVerified = false,
  int monthlyTotalAed = 0,
}) => User(
  id: 'usr_1',
  name: 'Test User',
  balance: Aed.of(balanceAed),
  isVerified: isVerified,
  monthlyTopUpTotal: Aed.of(monthlyTotalAed),
);

Beneficiary buildBeneficiary({
  String id = 'ben_1',
  String nickname = 'Mom',
  String phoneNumber = '+971501234567',
  bool isActive = true,
  int monthlyAed = 0,
}) => Beneficiary(
  id: id,
  nickname: nickname,
  phoneNumber: phoneNumber,
  isActive: isActive,
  monthlyTopUpAmount: Aed.of(monthlyAed),
);

List<Beneficiary> buildBeneficiaries(int count) => [
  for (var i = 0; i < count; i++)
    buildBeneficiary(
      id: 'ben_$i',
      nickname: 'Beneficiary $i',
      phoneNumber: '+97150000000$i',
    ),
];

TopUpReceipt buildReceipt({
  required User user,
  required Beneficiary beneficiary,
  int amountAed = 50,
}) => TopUpReceipt(
  transaction: TopUpTransaction(
    id: 'txn_1',
    beneficiaryId: beneficiary.id,
    beneficiaryNickname: beneficiary.nickname,
    phoneNumber: beneficiary.phoneNumber,
    amount: Aed.of(amountAed),
    fee: Aed.of(3),
    total: Aed.of(amountAed + 3),
    status: TopUpTransactionStatus.success,
    createdAt: DateTime(2026, 12, 21),
  ),
  user: user,
  beneficiary: beneficiary,
);
