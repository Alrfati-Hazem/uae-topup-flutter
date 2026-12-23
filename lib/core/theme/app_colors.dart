import 'package:material_ui/material_ui.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color success;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color warningContainer;
  final Color onWarningContainer;
  final Color info;
  final Color infoContainer;
  final Color onInfoContainer;
  final Color brandAccent;
  final List<Color> balanceCardGradient;
  final Color onBalanceCard;
  final Color cardShadow;

  const AppColors({
    required this.success,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.warningContainer,
    required this.onWarningContainer,
    required this.info,
    required this.infoContainer,
    required this.onInfoContainer,
    required this.brandAccent,
    required this.balanceCardGradient,
    required this.onBalanceCard,
    required this.cardShadow,
  });

  static const light = AppColors(
    success: Color(0xFF1B7F3B),
    successContainer: Color(0xFFE3F4E8),
    onSuccessContainer: Color(0xFF0B3D1B),
    warning: Color(0xFFA15C00),
    warningContainer: Color(0xFFFFF1DC),
    onWarningContainer: Color(0xFF4A2A00),
    info: Color(0xFF0F6E9E),
    infoContainer: Color(0xFFE3F2FA),
    onInfoContainer: Color(0xFF00426A),
    brandAccent: Color(0xFF1A93CC),
    balanceCardGradient: [Color(0xFF00426A), Color(0xFF1279AB)],
    onBalanceCard: Colors.white,
    cardShadow: Color(0x140B2235),
  );

  static const dark = AppColors(
    success: Color(0xFF7AD99A),
    successContainer: Color(0xFF113D22),
    onSuccessContainer: Color(0xFFD6F2DD),
    warning: Color(0xFFFFB960),
    warningContainer: Color(0xFF4A2D05),
    onWarningContainer: Color(0xFFFFE6C4),
    info: Color(0xFF7CC6EC),
    infoContainer: Color(0xFF0B3D5E),
    onInfoContainer: Color(0xFFD6EEFA),
    brandAccent: Color(0xFF4FB8E8),
    balanceCardGradient: [Color(0xFF062A44), Color(0xFF0D5A86)],
    onBalanceCard: Colors.white,
    cardShadow: Color(0x66000000),
  );

  @override
  AppColors copyWith({
    Color? success,
    Color? successContainer,
    Color? onSuccessContainer,
    Color? warning,
    Color? warningContainer,
    Color? onWarningContainer,
    Color? info,
    Color? infoContainer,
    Color? onInfoContainer,
    Color? brandAccent,
    List<Color>? balanceCardGradient,
    Color? onBalanceCard,
    Color? cardShadow,
  }) => AppColors(
    success: success ?? this.success,
    successContainer: successContainer ?? this.successContainer,
    onSuccessContainer: onSuccessContainer ?? this.onSuccessContainer,
    warning: warning ?? this.warning,
    warningContainer: warningContainer ?? this.warningContainer,
    onWarningContainer: onWarningContainer ?? this.onWarningContainer,
    info: info ?? this.info,
    infoContainer: infoContainer ?? this.infoContainer,
    onInfoContainer: onInfoContainer ?? this.onInfoContainer,
    brandAccent: brandAccent ?? this.brandAccent,
    balanceCardGradient: balanceCardGradient ?? this.balanceCardGradient,
    onBalanceCard: onBalanceCard ?? this.onBalanceCard,
    cardShadow: cardShadow ?? this.cardShadow,
  );

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color mix(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      success: mix(success, other.success),
      successContainer: mix(successContainer, other.successContainer),
      onSuccessContainer: mix(onSuccessContainer, other.onSuccessContainer),
      warning: mix(warning, other.warning),
      warningContainer: mix(warningContainer, other.warningContainer),
      onWarningContainer: mix(onWarningContainer, other.onWarningContainer),
      info: mix(info, other.info),
      infoContainer: mix(infoContainer, other.infoContainer),
      onInfoContainer: mix(onInfoContainer, other.onInfoContainer),
      brandAccent: mix(brandAccent, other.brandAccent),
      balanceCardGradient: [
        for (var i = 0; i < balanceCardGradient.length; i++)
          mix(balanceCardGradient[i], other.balanceCardGradient[i]),
      ],
      onBalanceCard: mix(onBalanceCard, other.onBalanceCard),
      cardShadow: mix(cardShadow, other.cardShadow),
    );
  }
}
