// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'beneficiaries_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BeneficiariesState {

 BaseStatus<void> get status; List<Beneficiary> get beneficiaries; bool get isFromCache; Set<String> get removingIds;/// Outcome of the last remove, for snackbars. Carries the removed
/// beneficiary on success.
 BaseStatus<Beneficiary> get removeStatus;
/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BeneficiariesStateCopyWith<BeneficiariesState> get copyWith => _$BeneficiariesStateCopyWithImpl<BeneficiariesState>(this as BeneficiariesState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BeneficiariesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.beneficiaries, beneficiaries)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache)&&const DeepCollectionEquality().equals(other.removingIds, removingIds)&&(identical(other.removeStatus, removeStatus) || other.removeStatus == removeStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(beneficiaries),isFromCache,const DeepCollectionEquality().hash(removingIds),removeStatus);

@override
String toString() {
  return 'BeneficiariesState(status: $status, beneficiaries: $beneficiaries, isFromCache: $isFromCache, removingIds: $removingIds, removeStatus: $removeStatus)';
}


}

/// @nodoc
abstract mixin class $BeneficiariesStateCopyWith<$Res>  {
  factory $BeneficiariesStateCopyWith(BeneficiariesState value, $Res Function(BeneficiariesState) _then) = _$BeneficiariesStateCopyWithImpl;
@useResult
$Res call({
 BaseStatus<void> status, List<Beneficiary> beneficiaries, bool isFromCache, Set<String> removingIds, BaseStatus<Beneficiary> removeStatus
});


$BaseStatusCopyWith<void, $Res> get status;$BaseStatusCopyWith<Beneficiary, $Res> get removeStatus;

}
/// @nodoc
class _$BeneficiariesStateCopyWithImpl<$Res>
    implements $BeneficiariesStateCopyWith<$Res> {
  _$BeneficiariesStateCopyWithImpl(this._self, this._then);

  final BeneficiariesState _self;
  final $Res Function(BeneficiariesState) _then;

/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? beneficiaries = null,Object? isFromCache = null,Object? removingIds = null,Object? removeStatus = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BaseStatus<void>,beneficiaries: null == beneficiaries ? _self.beneficiaries : beneficiaries // ignore: cast_nullable_to_non_nullable
as List<Beneficiary>,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,removingIds: null == removingIds ? _self.removingIds : removingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,removeStatus: null == removeStatus ? _self.removeStatus : removeStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<Beneficiary>,
  ));
}
/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<void, $Res> get status {
  
  return $BaseStatusCopyWith<void, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<Beneficiary, $Res> get removeStatus {
  
  return $BaseStatusCopyWith<Beneficiary, $Res>(_self.removeStatus, (value) {
    return _then(_self.copyWith(removeStatus: value));
  });
}
}


/// Adds pattern-matching-related methods to [BeneficiariesState].
extension BeneficiariesStatePatterns on BeneficiariesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BeneficiariesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BeneficiariesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BeneficiariesState value)  $default,){
final _that = this;
switch (_that) {
case _BeneficiariesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BeneficiariesState value)?  $default,){
final _that = this;
switch (_that) {
case _BeneficiariesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BaseStatus<void> status,  List<Beneficiary> beneficiaries,  bool isFromCache,  Set<String> removingIds,  BaseStatus<Beneficiary> removeStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BeneficiariesState() when $default != null:
return $default(_that.status,_that.beneficiaries,_that.isFromCache,_that.removingIds,_that.removeStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BaseStatus<void> status,  List<Beneficiary> beneficiaries,  bool isFromCache,  Set<String> removingIds,  BaseStatus<Beneficiary> removeStatus)  $default,) {final _that = this;
switch (_that) {
case _BeneficiariesState():
return $default(_that.status,_that.beneficiaries,_that.isFromCache,_that.removingIds,_that.removeStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BaseStatus<void> status,  List<Beneficiary> beneficiaries,  bool isFromCache,  Set<String> removingIds,  BaseStatus<Beneficiary> removeStatus)?  $default,) {final _that = this;
switch (_that) {
case _BeneficiariesState() when $default != null:
return $default(_that.status,_that.beneficiaries,_that.isFromCache,_that.removingIds,_that.removeStatus);case _:
  return null;

}
}

}

/// @nodoc


class _BeneficiariesState extends BeneficiariesState {
  const _BeneficiariesState({this.status = const BaseStatus.initial(), final  List<Beneficiary> beneficiaries = const [], this.isFromCache = false, final  Set<String> removingIds = const {}, this.removeStatus = const BaseStatus.initial()}): _beneficiaries = beneficiaries,_removingIds = removingIds,super._();
  

@override@JsonKey() final  BaseStatus<void> status;
 final  List<Beneficiary> _beneficiaries;
@override@JsonKey() List<Beneficiary> get beneficiaries {
  if (_beneficiaries is EqualUnmodifiableListView) return _beneficiaries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_beneficiaries);
}

@override@JsonKey() final  bool isFromCache;
 final  Set<String> _removingIds;
@override@JsonKey() Set<String> get removingIds {
  if (_removingIds is EqualUnmodifiableSetView) return _removingIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_removingIds);
}

/// Outcome of the last remove, for snackbars. Carries the removed
/// beneficiary on success.
@override@JsonKey() final  BaseStatus<Beneficiary> removeStatus;

/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BeneficiariesStateCopyWith<_BeneficiariesState> get copyWith => __$BeneficiariesStateCopyWithImpl<_BeneficiariesState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BeneficiariesState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._beneficiaries, _beneficiaries)&&(identical(other.isFromCache, isFromCache) || other.isFromCache == isFromCache)&&const DeepCollectionEquality().equals(other._removingIds, _removingIds)&&(identical(other.removeStatus, removeStatus) || other.removeStatus == removeStatus));
}


@override
int get hashCode => Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_beneficiaries),isFromCache,const DeepCollectionEquality().hash(_removingIds),removeStatus);

@override
String toString() {
  return 'BeneficiariesState(status: $status, beneficiaries: $beneficiaries, isFromCache: $isFromCache, removingIds: $removingIds, removeStatus: $removeStatus)';
}


}

/// @nodoc
abstract mixin class _$BeneficiariesStateCopyWith<$Res> implements $BeneficiariesStateCopyWith<$Res> {
  factory _$BeneficiariesStateCopyWith(_BeneficiariesState value, $Res Function(_BeneficiariesState) _then) = __$BeneficiariesStateCopyWithImpl;
@override @useResult
$Res call({
 BaseStatus<void> status, List<Beneficiary> beneficiaries, bool isFromCache, Set<String> removingIds, BaseStatus<Beneficiary> removeStatus
});


@override $BaseStatusCopyWith<void, $Res> get status;@override $BaseStatusCopyWith<Beneficiary, $Res> get removeStatus;

}
/// @nodoc
class __$BeneficiariesStateCopyWithImpl<$Res>
    implements _$BeneficiariesStateCopyWith<$Res> {
  __$BeneficiariesStateCopyWithImpl(this._self, this._then);

  final _BeneficiariesState _self;
  final $Res Function(_BeneficiariesState) _then;

/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? beneficiaries = null,Object? isFromCache = null,Object? removingIds = null,Object? removeStatus = null,}) {
  return _then(_BeneficiariesState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as BaseStatus<void>,beneficiaries: null == beneficiaries ? _self._beneficiaries : beneficiaries // ignore: cast_nullable_to_non_nullable
as List<Beneficiary>,isFromCache: null == isFromCache ? _self.isFromCache : isFromCache // ignore: cast_nullable_to_non_nullable
as bool,removingIds: null == removingIds ? _self._removingIds : removingIds // ignore: cast_nullable_to_non_nullable
as Set<String>,removeStatus: null == removeStatus ? _self.removeStatus : removeStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<Beneficiary>,
  ));
}

/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<void, $Res> get status {
  
  return $BaseStatusCopyWith<void, $Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of BeneficiariesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<Beneficiary, $Res> get removeStatus {
  
  return $BaseStatusCopyWith<Beneficiary, $Res>(_self.removeStatus, (value) {
    return _then(_self.copyWith(removeStatus: value));
  });
}
}

// dart format on
