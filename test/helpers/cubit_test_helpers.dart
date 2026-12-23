import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> expectEmits<S>(
  Cubit<S> cubit,
  Future<void> Function() act,
  List<Object?> expected,
) async {
  final emitted = <S>[];
  final subscription = cubit.stream.listen(emitted.add);
  await act();
  await Future<void>.delayed(Duration.zero);
  await subscription.cancel();
  expect(emitted, expected);
}
