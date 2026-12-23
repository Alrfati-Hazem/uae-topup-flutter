import 'package:equatable/equatable.dart';

import '../../../../core/entities/money.dart';

enum TopUpTransactionStatus {
  success,
  pending,
  failed;

  static TopUpTransactionStatus fromString(String? value) => values.firstWhere(
    (status) => status.name == value?.toLowerCase(),
    orElse: () => TopUpTransactionStatus.pending,
  );
}

class TopUpTransaction extends Equatable {
  final String id;
  final String beneficiaryId;
  final String beneficiaryNickname;
  final String phoneNumber;
  final Money amount;
  final Money fee;
  final Money total;
  final TopUpTransactionStatus status;
  final DateTime createdAt;

  const TopUpTransaction({
    required this.id,
    required this.beneficiaryId,
    required this.beneficiaryNickname,
    required this.phoneNumber,
    required this.amount,
    required this.fee,
    required this.total,
    required this.status,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    beneficiaryId,
    beneficiaryNickname,
    phoneNumber,
    amount,
    fee,
    total,
    status,
    createdAt,
  ];
}
