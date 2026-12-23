// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'top_up_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TopUpState {

 User? get user; Beneficiary? get beneficiary; List<Money> get options; BaseStatus<void> get optionsStatus; bool get optionsFromCache; TopUpLimits? get limits;/// One quote per option, recomputed whenever inputs change.
 Map<Money, TopUpQuote> get quotes; Money? get selectedAmount; String? get idempotencyKey; BaseStatus<TopUpReceipt> get submitStatus;
/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TopUpStateCopyWith<TopUpState> get copyWith => _$TopUpStateCopyWithImpl<TopUpState>(this as TopUpState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TopUpState&&(identical(other.user, user) || other.user == user)&&(identical(other.beneficiary, beneficiary) || other.beneficiary == beneficiary)&&const DeepCollectionEquality().equals(other.options, options)&&(identical(other.optionsStatus, optionsStatus) || other.optionsStatus == optionsStatus)&&(identical(other.optionsFromCache, optionsFromCache) || other.optionsFromCache == optionsFromCache)&&(identical(other.limits, limits) || other.limits == limits)&&const DeepCollectionEquality().equals(other.quotes, quotes)&&(identical(other.selectedAmount, selectedAmount) || other.selectedAmount == selectedAmount)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus));
}


@override
int get hashCode => Object.hash(runtimeType,user,beneficiary,const DeepCollectionEquality().hash(options),optionsStatus,optionsFromCache,limits,const DeepCollectionEquality().hash(quotes),selectedAmount,idempotencyKey,submitStatus);

@override
String toString() {
  return 'TopUpState(user: $user, beneficiary: $beneficiary, options: $options, optionsStatus: $optionsStatus, optionsFromCache: $optionsFromCache, limits: $limits, quotes: $quotes, selectedAmount: $selectedAmount, idempotencyKey: $idempotencyKey, submitStatus: $submitStatus)';
}


}

/// @nodoc
abstract mixin class $TopUpStateCopyWith<$Res>  {
  factory $TopUpStateCopyWith(TopUpState value, $Res Function(TopUpState) _then) = _$TopUpStateCopyWithImpl;
@useResult
$Res call({
 User? user, Beneficiary? beneficiary, List<Money> options, BaseStatus<void> optionsStatus, bool optionsFromCache, TopUpLimits? limits, Map<Money, TopUpQuote> quotes, Money? selectedAmount, String? idempotencyKey, BaseStatus<TopUpReceipt> submitStatus
});


$BaseStatusCopyWith<void, $Res> get optionsStatus;$BaseStatusCopyWith<TopUpReceipt, $Res> get submitStatus;

}
/// @nodoc
class _$TopUpStateCopyWithImpl<$Res>
    implements $TopUpStateCopyWith<$Res> {
  _$TopUpStateCopyWithImpl(this._self, this._then);

  final TopUpState _self;
  final $Res Function(TopUpState) _then;

/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? user = freezed,Object? beneficiary = freezed,Object? options = null,Object? optionsStatus = null,Object? optionsFromCache = null,Object? limits = freezed,Object? quotes = null,Object? selectedAmount = freezed,Object? idempotencyKey = freezed,Object? submitStatus = null,}) {
  return _then(_self.copyWith(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,beneficiary: freezed == beneficiary ? _self.beneficiary : beneficiary // ignore: cast_nullable_to_non_nullable
as Beneficiary?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<Money>,optionsStatus: null == optionsStatus ? _self.optionsStatus : optionsStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<void>,optionsFromCache: null == optionsFromCache ? _self.optionsFromCache : optionsFromCache // ignore: cast_nullable_to_non_nullable
as bool,limits: freezed == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as TopUpLimits?,quotes: null == quotes ? _self.quotes : quotes // ignore: cast_nullable_to_non_nullable
as Map<Money, TopUpQuote>,selectedAmount: freezed == selectedAmount ? _self.selectedAmount : selectedAmount // ignore: cast_nullable_to_non_nullable
as Money?,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<TopUpReceipt>,
  ));
}
/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<void, $Res> get optionsStatus {
  
  return $BaseStatusCopyWith<void, $Res>(_self.optionsStatus, (value) {
    return _then(_self.copyWith(optionsStatus: value));
  });
}/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<TopUpReceipt, $Res> get submitStatus {
  
  return $BaseStatusCopyWith<TopUpReceipt, $Res>(_self.submitStatus, (value) {
    return _then(_self.copyWith(submitStatus: value));
  });
}
}


/// Adds pattern-matching-related methods to [TopUpState].
extension TopUpStatePatterns on TopUpState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TopUpState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TopUpState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TopUpState value)  $default,){
final _that = this;
switch (_that) {
case _TopUpState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TopUpState value)?  $default,){
final _that = this;
switch (_that) {
case _TopUpState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( User? user,  Beneficiary? beneficiary,  List<Money> options,  BaseStatus<void> optionsStatus,  bool optionsFromCache,  TopUpLimits? limits,  Map<Money, TopUpQuote> quotes,  Money? selectedAmount,  String? idempotencyKey,  BaseStatus<TopUpReceipt> submitStatus)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TopUpState() when $default != null:
return $default(_that.user,_that.beneficiary,_that.options,_that.optionsStatus,_that.optionsFromCache,_that.limits,_that.quotes,_that.selectedAmount,_that.idempotencyKey,_that.submitStatus);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( User? user,  Beneficiary? beneficiary,  List<Money> options,  BaseStatus<void> optionsStatus,  bool optionsFromCache,  TopUpLimits? limits,  Map<Money, TopUpQuote> quotes,  Money? selectedAmount,  String? idempotencyKey,  BaseStatus<TopUpReceipt> submitStatus)  $default,) {final _that = this;
switch (_that) {
case _TopUpState():
return $default(_that.user,_that.beneficiary,_that.options,_that.optionsStatus,_that.optionsFromCache,_that.limits,_that.quotes,_that.selectedAmount,_that.idempotencyKey,_that.submitStatus);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( User? user,  Beneficiary? beneficiary,  List<Money> options,  BaseStatus<void> optionsStatus,  bool optionsFromCache,  TopUpLimits? limits,  Map<Money, TopUpQuote> quotes,  Money? selectedAmount,  String? idempotencyKey,  BaseStatus<TopUpReceipt> submitStatus)?  $default,) {final _that = this;
switch (_that) {
case _TopUpState() when $default != null:
return $default(_that.user,_that.beneficiary,_that.options,_that.optionsStatus,_that.optionsFromCache,_that.limits,_that.quotes,_that.selectedAmount,_that.idempotencyKey,_that.submitStatus);case _:
  return null;

}
}

}

/// @nodoc


class _TopUpState extends TopUpState {
  const _TopUpState({this.user, this.beneficiary, final  List<Money> options = const [], this.optionsStatus = const BaseStatus.initial(), this.optionsFromCache = false, this.limits, final  Map<Money, TopUpQuote> quotes = const {}, this.selectedAmount, this.idempotencyKey, this.submitStatus = const BaseStatus.initial()}): _options = options,_quotes = quotes,super._();
  

@override final  User? user;
@override final  Beneficiary? beneficiary;
 final  List<Money> _options;
@override@JsonKey() List<Money> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override@JsonKey() final  BaseStatus<void> optionsStatus;
@override@JsonKey() final  bool optionsFromCache;
@override final  TopUpLimits? limits;
/// One quote per option, recomputed whenever inputs change.
 final  Map<Money, TopUpQuote> _quotes;
/// One quote per option, recomputed whenever inputs change.
@override@JsonKey() Map<Money, TopUpQuote> get quotes {
  if (_quotes is EqualUnmodifiableMapView) return _quotes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_quotes);
}

@override final  Money? selectedAmount;
@override final  String? idempotencyKey;
@override@JsonKey() final  BaseStatus<TopUpReceipt> submitStatus;

/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TopUpStateCopyWith<_TopUpState> get copyWith => __$TopUpStateCopyWithImpl<_TopUpState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TopUpState&&(identical(other.user, user) || other.user == user)&&(identical(other.beneficiary, beneficiary) || other.beneficiary == beneficiary)&&const DeepCollectionEquality().equals(other._options, _options)&&(identical(other.optionsStatus, optionsStatus) || other.optionsStatus == optionsStatus)&&(identical(other.optionsFromCache, optionsFromCache) || other.optionsFromCache == optionsFromCache)&&(identical(other.limits, limits) || other.limits == limits)&&const DeepCollectionEquality().equals(other._quotes, _quotes)&&(identical(other.selectedAmount, selectedAmount) || other.selectedAmount == selectedAmount)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus));
}


@override
int get hashCode => Object.hash(runtimeType,user,beneficiary,const DeepCollectionEquality().hash(_options),optionsStatus,optionsFromCache,limits,const DeepCollectionEquality().hash(_quotes),selectedAmount,idempotencyKey,submitStatus);

@override
String toString() {
  return 'TopUpState(user: $user, beneficiary: $beneficiary, options: $options, optionsStatus: $optionsStatus, optionsFromCache: $optionsFromCache, limits: $limits, quotes: $quotes, selectedAmount: $selectedAmount, idempotencyKey: $idempotencyKey, submitStatus: $submitStatus)';
}


}

/// @nodoc
abstract mixin class _$TopUpStateCopyWith<$Res> implements $TopUpStateCopyWith<$Res> {
  factory _$TopUpStateCopyWith(_TopUpState value, $Res Function(_TopUpState) _then) = __$TopUpStateCopyWithImpl;
@override @useResult
$Res call({
 User? user, Beneficiary? beneficiary, List<Money> options, BaseStatus<void> optionsStatus, bool optionsFromCache, TopUpLimits? limits, Map<Money, TopUpQuote> quotes, Money? selectedAmount, String? idempotencyKey, BaseStatus<TopUpReceipt> submitStatus
});


@override $BaseStatusCopyWith<void, $Res> get optionsStatus;@override $BaseStatusCopyWith<TopUpReceipt, $Res> get submitStatus;

}
/// @nodoc
class __$TopUpStateCopyWithImpl<$Res>
    implements _$TopUpStateCopyWith<$Res> {
  __$TopUpStateCopyWithImpl(this._self, this._then);

  final _TopUpState _self;
  final $Res Function(_TopUpState) _then;

/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? user = freezed,Object? beneficiary = freezed,Object? options = null,Object? optionsStatus = null,Object? optionsFromCache = null,Object? limits = freezed,Object? quotes = null,Object? selectedAmount = freezed,Object? idempotencyKey = freezed,Object? submitStatus = null,}) {
  return _then(_TopUpState(
user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as User?,beneficiary: freezed == beneficiary ? _self.beneficiary : beneficiary // ignore: cast_nullable_to_non_nullable
as Beneficiary?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<Money>,optionsStatus: null == optionsStatus ? _self.optionsStatus : optionsStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<void>,optionsFromCache: null == optionsFromCache ? _self.optionsFromCache : optionsFromCache // ignore: cast_nullable_to_non_nullable
as bool,limits: freezed == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as TopUpLimits?,quotes: null == quotes ? _self._quotes : quotes // ignore: cast_nullable_to_non_nullable
as Map<Money, TopUpQuote>,selectedAmount: freezed == selectedAmount ? _self.selectedAmount : selectedAmount // ignore: cast_nullable_to_non_nullable
as Money?,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as BaseStatus<TopUpReceipt>,
  ));
}

/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<void, $Res> get optionsStatus {
  
  return $BaseStatusCopyWith<void, $Res>(_self.optionsStatus, (value) {
    return _then(_self.copyWith(optionsStatus: value));
  });
}/// Create a copy of TopUpState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BaseStatusCopyWith<TopUpReceipt, $Res> get submitStatus {
  
  return $BaseStatusCopyWith<TopUpReceipt, $Res>(_self.submitStatus, (value) {
    return _then(_self.copyWith(submitStatus: value));
  });
}
}

// dart format on
