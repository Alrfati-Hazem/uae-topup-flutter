import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class BeneficiaryAvatar extends StatelessWidget {
  final String nickname;

  final double radius;

  const BeneficiaryAvatar({
    super.key,
    required this.nickname,
    this.radius = 24,
  });

  static const List<Color> _palette = [
    Color(0xFF1565C0),
    Color(0xFF00897B),
    Color(0xFF6A1B9A),
    Color(0xFFC62828),
    Color(0xFFEF6C00),
    Color(0xFF2E7D32),
    Color(0xFF4527A0),
    Color(0xFF00838F),
  ];

  String get _initials {
    final words = nickname.trim().split(RegExp(r'\s+'));
    final letters = words
        .where((word) => word.isNotEmpty)
        .take(2)
        .map((word) => word.characters.first.toUpperCase())
        .join();
    return letters.isEmpty ? '?' : letters;
  }

  static int _stableHash(String value) => value
      .trim()
      .toLowerCase()
      .codeUnits
      .fold(0, (hash, unit) => (hash * 31 + unit) & 0x7fffffff);

  @override
  Widget build(BuildContext context) {
    final color = _palette[_stableHash(nickname) % _palette.length];
    return ExcludeSemantics(
      child: CircleAvatar(
        radius: radius.r,
        backgroundColor: color.withValues(alpha: 0.15),
        child: Text(
          _initials,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w700,
            fontSize: (radius * 0.7).sp,
          ),
        ),
      ),
    );
  }
}
