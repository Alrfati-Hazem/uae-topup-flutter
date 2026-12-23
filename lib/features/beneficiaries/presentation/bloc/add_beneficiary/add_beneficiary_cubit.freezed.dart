// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_beneficiary_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddBeneficiaryState {

 String get nickname; String get phoneNumber; List<Beneficiary> get existingBeneficiaries; bool get showErrors; BaseStatus<Beneficiary> get submitStatus;
/// Create a copy of AddBeneficiaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddBeneficiaryStateCopyWith<AddBeneficiaryState> get copyWith => _$AddBeneficiaryStateCopyWithImpl<AddBeneficiaryState>(this as AddBeneficiaryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddBeneficiaryState&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&const DeepCollectionEquality().equals(other.existingBeneficiaries, existingBeneficiaries)&&(identical(other.showErrors, showErrors) || other.showErrors == showErrors)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus));
}


@override
int get hashCode => Object.hash(runtimeType,nickname,phoneNumber,const DeepCollectionEquality().hash(existingBeneficiaries),showErrors,submitStatus);

@override
String toString() {
  return 'AddBeneficiaryState(nickname: $nickname, phoneNumber: $phoneNumber, existingBeneficiaries: $existingBeneficiaries, showErrors: $showErrors, submitStatus: $submitStatus)';
}


}

/// @nodoc
abstract mixin class $AddBeneficiaryStateCopyWith<$Res>  {
  factory $AddBeneficiaryStateCopyWith(AddBeneficiaryState value, $Res Function(AddBeneficiaryState) _then) = _$AddBeneficiaryStateCopyWithImpl;
@useResult
$Res call({
 String nickname, String phoneNumber, List<Beneficiary> existingBeneficiaries, bool showErrors, BaseStatus<Beneficiary> submitStatus
});


$BaseStatusCopyWith<Beneficiary, $Res> get submitStatus;

}
/// @nodoc
class _$AddBeneficiaryStateCopyWithImpl<$Res>
    implements $AddBeneficiaryStateCopyWith<$Res> {
  _$AddBeneficiaryStateCopyWithImpl(this._self, this._then);

  final AddBeneficiaryState _self;
  final $Res Function(AddBeneficiaryState) _then;

/// Create a copy of AddBeneficiaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,Object? phoneNumber = null,Object? existingBeneficiaries = null,Object? showErrors = null,Object? submitStatus = null,}) {
  return _then(_self.copyWith(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,existingBeneficiaries: null == existingBeneficiaries ? _self.existingBeneficiaries : existingBeneficiaries // ignore: cast_nullable_to_non_nullable
as List<Beneficiary>,showErrors: null == showErrors ? _self.showErrors : showErrors // ignore: cast_nullable_to_non_nullable
as bool,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<Beneficiary>,
  ));
}
/// Create a copy of AddBeneficiaryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<Beneficiary, $Res> get submitStatus {
  
  return $BaseStatusCopyWith<Beneficiary, $Res>(_self.submitStatus, (value) {
    return _then(_self.copyWith(submitStatus: value));
  });
}
}


/// Adds pattern-matching-related methods to [AddBeneficiaryState].
extension AddBeneficiaryStatePatterns on AddBeneficiaryState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddBeneficiaryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddBeneficiaryState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddBeneficiaryState value)  $default,){
final _that = this;
switch (_that) {
case _AddBeneficiaryState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddBeneficiaryState value)?  $default,){
final _that = this;
switch (_that) {
case _AddBeneficiaryState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nickname,  String phoneNumber,  List<Beneficiary> existingBeneficiaries,  bool showErrors,  BaseStatus<Beneficiary> submitStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddBeneficiaryState() when $default != null:
return $default(_that.nickname,_that.phoneNumber,_that.existingBeneficiaries,_that.showErrors,_that.submitStatus);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nickname,  String phoneNumber,  List<Beneficiary> existingBeneficiaries,  bool showErrors,  BaseStatus<Beneficiary> submitStatus)  $default,) {final _that = this;
switch (_that) {
case _AddBeneficiaryState():
return $default(_that.nickname,_that.phoneNumber,_that.existingBeneficiaries,_that.showErrors,_that.submitStatus);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nickname,  String phoneNumber,  List<Beneficiary> existingBeneficiaries,  bool showErrors,  BaseStatus<Beneficiary> submitStatus)?  $default,) {final _that = this;
switch (_that) {
case _AddBeneficiaryState() when $default != null:
return $default(_that.nickname,_that.phoneNumber,_that.existingBeneficiaries,_that.showErrors,_that.submitStatus);case _:
  return null;

}
}

}

/// @nodoc


class _AddBeneficiaryState extends AddBeneficiaryState {
  const _AddBeneficiaryState({this.nickname = '', this.phoneNumber = '', final  List<Beneficiary> existingBeneficiaries = const [], this.showErrors = false, this.submitStatus = const BaseStatus.initial()}): _existingBeneficiaries = existingBeneficiaries,super._();
  

@override@JsonKey() final  String nickname;
@override@JsonKey() final  String phoneNumber;
 final  List<Beneficiary> _existingBeneficiaries;
@override@JsonKey() List<Beneficiary> get existingBeneficiaries {
  if (_existingBeneficiaries is EqualUnmodifiableListView) return _existingBeneficiaries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_existingBeneficiaries);
}

@override@JsonKey() final  bool showErrors;
@override@JsonKey() final  BaseStatus<Beneficiary> submitStatus;

/// Create a copy of AddBeneficiaryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddBeneficiaryStateCopyWith<_AddBeneficiaryState> get copyWith => __$AddBeneficiaryStateCopyWithImpl<_AddBeneficiaryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddBeneficiaryState&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.phoneNumber, phoneNumber) || other.phoneNumber == phoneNumber)&&const DeepCollectionEquality().equals(other._existingBeneficiaries, _existingBeneficiaries)&&(identical(other.showErrors, showErrors) || other.showErrors == showErrors)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus));
}


@override
int get hashCode => Object.hash(runtimeType,nickname,phoneNumber,const DeepCollectionEquality().hash(_existingBeneficiaries),showErrors,submitStatus);

@override
String toString() {
  return 'AddBeneficiaryState(nickname: $nickname, phoneNumber: $phoneNumber, existingBeneficiaries: $existingBeneficiaries, showErrors: $showErrors, submitStatus: $submitStatus)';
}


}

/// @nodoc
abstract mixin class _$AddBeneficiaryStateCopyWith<$Res> implements $AddBeneficiaryStateCopyWith<$Res> {
  factory _$AddBeneficiaryStateCopyWith(_AddBeneficiaryState value, $Res Function(_AddBeneficiaryState) _then) = __$AddBeneficiaryStateCopyWithImpl;
@override @useResult
$Res call({
 String nickname, String phoneNumber, List<Beneficiary> existingBeneficiaries, bool showErrors, BaseStatus<Beneficiary> submitStatus
});


@override $BaseStatusCopyWith<Beneficiary, $Res> get submitStatus;

}
/// @nodoc
class __$AddBeneficiaryStateCopyWithImpl<$Res>
    implements _$AddBeneficiaryStateCopyWith<$Res> {
  __$AddBeneficiaryStateCopyWithImpl(this._self, this._then);

  final _AddBeneficiaryState _self;
  final $Res Function(_AddBeneficiaryState) _then;

/// Create a copy of AddBeneficiaryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nickname = null,Object? phoneNumber = null,Object? existingBeneficiaries = null,Object? showErrors = null,Object? submitStatus = null,}) {
  return _then(_AddBeneficiaryState(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,phoneNumber: null == phoneNumber ? _self.phoneNumber : phoneNumber // ignore: cast_nullable_to_non_nullable
as String,existingBeneficiaries: null == existingBeneficiaries ? _self._existingBeneficiaries : existingBeneficiaries // ignore: cast_nullable_to_non_nullable
as List<Beneficiary>,showErrors: null == showErrors ? _self.showErrors : showErrors // ignore: cast_nullable_to_non_nullable
as bool,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<Beneficiary>,
  ));
}

/// Create a copy of AddBeneficiaryState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<Beneficiary, $Res> get submitStatus {
  
  return $BaseStatusCopyWith<Beneficiary, $Res>(_self.submitStatus, (value) {
    return _then(_self.copyWith(submitStatus: value));
  });
}
}

// dart format on
