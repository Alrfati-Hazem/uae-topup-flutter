import 'package:freezed_annotation/freezed_annotation.dart';

import '../entities/app_base_error.dart';

part 'base_status.freezed.dart';

@freezed
sealed class BaseStatus<T> with _$BaseStatus<T> {
  const factory BaseStatus.initial() = Initial<T>;

  const factory BaseStatus.changed() = Changed<T>;

  const factory BaseStatus.loading() = Loading<T>;

  const factory BaseStatus.success([T? data]) = Success<T>;

  const factory BaseStatus.failure([AppBaseError? error]) = Failure<T>;
}

extension BaseStatusX<T> on BaseStatus<T> {
  bool get isInitial => this is Initial<T>;
  bool get isLoading => this is Loading<T>;
  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is Failure<T>;

  AppBaseError? get errorOrNull => switch (this) {
    Failure(:final error) => error,
    _ => null,
  };
}
