import 'package:equatable/equatable.dart';

import '../../../account/domain/entities/user.dart';
import '../../../beneficiaries/domain/entities/beneficiary.dart';
import 'top_up_transaction.dart';

class TopUpReceipt extends Equatable {
  final TopUpTransaction transaction;
  final User user;
  final Beneficiary beneficiary;

  const TopUpReceipt({
    required this.transaction,
    required this.user,
    required this.beneficiary,
  });

  @override
  List<Object?> get props => [transaction, user, beneficiary];
}
