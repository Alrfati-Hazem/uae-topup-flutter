import 'package:json_annotation/json_annotation.dart';

import '../../../../../core/entities/money.dart';

part 'top_up_options_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class TopUpOptionsResponse {
  final List<num>? amounts;
  final String? currency;

  TopUpOptionsResponse({this.amounts, this.currency});

  factory TopUpOptionsResponse.fromJson(Map<String, dynamic> json) =>
      _$TopUpOptionsResponseFromJson(json);

  Map<String, dynamic> toJson() => _$TopUpOptionsResponseToJson(this);
}

extension TopUpOptionsResponseMapper on TopUpOptionsResponse {
  List<Money> toEntity() {
    final options =
        (amounts ?? const <num>[])
            .map(Aed.fromNum)
            .where((amount) => amount.isPositive)
            .toSet()
            .toList()
          ..sort();
    return List.unmodifiable(options);
  }
}
