import 'package:json_annotation/json_annotation.dart';

import '../../../../account/data/models/responses/user_response.dart';
import '../../../../beneficiaries/data/models/responses/beneficiary_response.dart';
import '../../../domain/entities/top_up_receipt.dart';
import 'transaction_response.dart';

part 'top_up_receipt_response.g.dart';

@JsonSerializable(createToJson: false, fieldRename: FieldRename.snake)
class TopUpReceiptResponse {
  final TransactionResponse? transaction;
  final UserResponse? user;
  final BeneficiaryResponse? beneficiary;

  TopUpReceiptResponse({this.transaction, this.user, this.beneficiary});

  factory TopUpReceiptResponse.fromJson(Map<String, dynamic> json) =>
      _$TopUpReceiptResponseFromJson(json);
}

extension TopUpReceiptResponseMapper on TopUpReceiptResponse {
  TopUpReceipt toEntity() => TopUpReceipt(
    transaction: (transaction ?? TransactionResponse()).toEntity(),
    user: (user ?? UserResponse()).toEntity(),
    beneficiary: (beneficiary ?? BeneficiaryResponse()).toEntity(),
  );
}
