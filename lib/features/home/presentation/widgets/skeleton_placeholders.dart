import '../../../../core/entities/money.dart';
import '../../../account/domain/entities/user.dart';
import '../../../beneficiaries/domain/entities/beneficiary.dart';

class SkeletonPlaceholders {
  const SkeletonPlaceholders._();

  static final User user = User(
    id: 'skeleton',
    name: 'Loading name',
    balance: Aed.of(1000),
    isVerified: false,
    monthlyTopUpTotal: Aed.of(100),
  );

  static final List<Beneficiary> beneficiaries = List.unmodifiable([
    Beneficiary(
      id: 'skeleton-1',
      nickname: 'Beneficiary name',
      phoneNumber: '+971500000000',
      isActive: true,
      monthlyTopUpAmount: Aed.of(100),
    ),
    Beneficiary(
      id: 'skeleton-2',
      nickname: 'Beneficiary',
      phoneNumber: '+971500000000',
      isActive: true,
      monthlyTopUpAmount: Aed.of(50),
    ),
    Beneficiary(
      id: 'skeleton-3',
      nickname: 'Name',
      phoneNumber: '+971500000000',
      isActive: true,
      monthlyTopUpAmount: Aed.of(10),
    ),
  ]);
}
