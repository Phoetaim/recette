// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe_types.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RecipeTypes {

 int? get id; String get name; int get color;
/// Create a copy of RecipeTypes
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecipeTypesCopyWith<RecipeTypes> get copyWith => _$RecipeTypesCopyWithImpl<RecipeTypes>(this as RecipeTypes, _$identity);

  /// Serializes this RecipeTypes to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecipeTypes&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,color);

@override
String toString() {
  return 'RecipeTypes(id: $id, name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class $RecipeTypesCopyWith<$Res>  {
  factory $RecipeTypesCopyWith(RecipeTypes value, $Res Function(RecipeTypes) _then) = _$RecipeTypesCopyWithImpl;
@useResult
$Res call({
 int? id, String name, int color
});




}
/// @nodoc
class _$RecipeTypesCopyWithImpl<$Res>
    implements $RecipeTypesCopyWith<$Res> {
  _$RecipeTypesCopyWithImpl(this._self, this._then);

  final RecipeTypes _self;
  final $Res Function(RecipeTypes) _then;

/// Create a copy of RecipeTypes
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? color = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RecipeTypes].
extension RecipeTypesPatterns on RecipeTypes {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecipeTypes value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecipeTypes() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecipeTypes value)  $default,){
final _that = this;
switch (_that) {
case _RecipeTypes():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecipeTypes value)?  $default,){
final _that = this;
switch (_that) {
case _RecipeTypes() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  int color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecipeTypes() when $default != null:
return $default(_that.id,_that.name,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  int color)  $default,) {final _that = this;
switch (_that) {
case _RecipeTypes():
return $default(_that.id,_that.name,_that.color);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  int color)?  $default,) {final _that = this;
switch (_that) {
case _RecipeTypes() when $default != null:
return $default(_that.id,_that.name,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RecipeTypes extends RecipeTypes {
  const _RecipeTypes({this.id, required this.name, required this.color}): super._();
  factory _RecipeTypes.fromJson(Map<String, dynamic> json) => _$RecipeTypesFromJson(json);

@override final  int? id;
@override final  String name;
@override final  int color;

/// Create a copy of RecipeTypes
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecipeTypesCopyWith<_RecipeTypes> get copyWith => __$RecipeTypesCopyWithImpl<_RecipeTypes>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RecipeTypesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecipeTypes&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,color);

@override
String toString() {
  return 'RecipeTypes(id: $id, name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class _$RecipeTypesCopyWith<$Res> implements $RecipeTypesCopyWith<$Res> {
  factory _$RecipeTypesCopyWith(_RecipeTypes value, $Res Function(_RecipeTypes) _then) = __$RecipeTypesCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, int color
});




}
/// @nodoc
class __$RecipeTypesCopyWithImpl<$Res>
    implements _$RecipeTypesCopyWith<$Res> {
  __$RecipeTypesCopyWithImpl(this._self, this._then);

  final _RecipeTypes _self;
  final $Res Function(_RecipeTypes) _then;

/// Create a copy of RecipeTypes
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? color = null,}) {
  return _then(_RecipeTypes(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
