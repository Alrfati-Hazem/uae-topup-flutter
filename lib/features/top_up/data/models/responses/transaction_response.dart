import 'package:json_annotation/json_annotation.dart';

import '../../../../../core/entities/money.dart';
import '../../../domain/entities/top_up_transaction.dart';

part 'transaction_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TransactionResponse {
  final String? id;
  final String? beneficiaryId;
  final String? beneficiaryNickname;
  final String? phoneNumber;
  final num? amount;
  final num? fee;
  final num? total;
  final String? status;
  final DateTime? createdAt;

  TransactionResponse({
    this.id,
    this.beneficiaryId,
    this.beneficiaryNickname,
    this.phoneNumber,
    this.amount,
    this.fee,
    this.total,
    this.status,
    this.createdAt,
  });

  factory TransactionResponse.fromJson(Map<String, dynamic> json) =>
      _$TransactionResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TransactionResponseToJson(this);
}

extension TransactionResponseMapper on TransactionResponse {
  TopUpTransaction toEntity() {
    final amountValue = Aed.fromNum(amount ?? 0);
    final feeValue = Aed.fromNum(fee ?? 0);
    return TopUpTransaction(
      id: id ?? '',
      beneficiaryId: beneficiaryId ?? '',
      beneficiaryNickname: beneficiaryNickname ?? '',
      phoneNumber: phoneNumber ?? '',
      amount: amountValue,
      fee: feeValue,
      total: total == null ? amountValue + feeValue : Aed.fromNum(total!),
      status: TopUpTransactionStatus.fromString(status),
      createdAt: (createdAt ?? DateTime.fromMillisecondsSinceEpoch(0))
          .toLocal(),
    );
  }
}
