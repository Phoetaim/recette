// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'raw_recipe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RawRecipe {

/// e.g. 0
 int? get id;/// e.g. 'Tarte à la tomate'
 String get name;// e.g. 0,...
 int get type; bool get isVegetarian;/// e.g. '1h'
 String get preparationTime;/// e.g. '45''
 String get cookingTime;/// e.g. 4
 int get nbOfPeople;/// e.g. [1, 323]
 List<int> get ingredientWithQuantityIds;/// e.g. 'Prépare la tarte\nCuis la'
 String get steps;/// e.g https://www.marmiton.org/recettes/recette_pates-carbonara_21229.aspx
 String get source;
/// Create a copy of RawRecipe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RawRecipeCopyWith<RawRecipe> get copyWith => _$RawRecipeCopyWithImpl<RawRecipe>(this as RawRecipe, _$identity);

  /// Serializes this RawRecipe to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RawRecipe&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.isVegetarian, isVegetarian) || other.isVegetarian == isVegetarian)&&(identical(other.preparationTime, preparationTime) || other.preparationTime == preparationTime)&&(identical(other.cookingTime, cookingTime) || other.cookingTime == cookingTime)&&(identical(other.nbOfPeople, nbOfPeople) || other.nbOfPeople == nbOfPeople)&&const DeepCollectionEquality().equals(other.ingredientWithQuantityIds, ingredientWithQuantityIds)&&(identical(other.steps, steps) || other.steps == steps)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,isVegetarian,preparationTime,cookingTime,nbOfPeople,const DeepCollectionEquality().hash(ingredientWithQuantityIds),steps,source);

@override
String toString() {
  return 'RawRecipe(id: $id, name: $name, type: $type, isVegetarian: $isVegetarian, preparationTime: $preparationTime, cookingTime: $cookingTime, nbOfPeople: $nbOfPeople, ingredientWithQuantityIds: $ingredientWithQuantityIds, steps: $steps, source: $source)';
}


}

/// @nodoc
abstract mixin class $RawRecipeCopyWith<$Res>  {
  factory $RawRecipeCopyWith(RawRecipe value, $Res Function(RawRecipe) _then) = _$RawRecipeCopyWithImpl;
@useResult
$Res call({
 int? id, String name, int type, bool isVegetarian, String preparationTime, String cookingTime, int nbOfPeople, List<int> ingredientWithQuantityIds, String steps, String source
});




}
/// @nodoc
class _$RawRecipeCopyWithImpl<$Res>
    implements $RawRecipeCopyWith<$Res> {
  _$RawRecipeCopyWithImpl(this._self, this._then);

  final RawRecipe _self;
  final $Res Function(RawRecipe) _then;

/// Create a copy of RawRecipe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? type = null,Object? isVegetarian = null,Object? preparationTime = null,Object? cookingTime = null,Object? nbOfPeople = null,Object? ingredientWithQuantityIds = null,Object? steps = null,Object? source = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,isVegetarian: null == isVegetarian ? _self.isVegetarian : isVegetarian // ignore: cast_nullable_to_non_nullable
as bool,preparationTime: null == preparationTime ? _self.preparationTime : preparationTime // ignore: cast_nullable_to_non_nullable
as String,cookingTime: null == cookingTime ? _self.cookingTime : cookingTime // ignore: cast_nullable_to_non_nullable
as String,nbOfPeople: null == nbOfPeople ? _self.nbOfPeople : nbOfPeople // ignore: cast_nullable_to_non_nullable
as int,ingredientWithQuantityIds: null == ingredientWithQuantityIds ? _self.ingredientWithQuantityIds : ingredientWithQuantityIds // ignore: cast_nullable_to_non_nullable
as List<int>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RawRecipe].
extension RawRecipePatterns on RawRecipe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RawRecipe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RawRecipe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RawRecipe value)  $default,){
final _that = this;
switch (_that) {
case _RawRecipe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RawRecipe value)?  $default,){
final _that = this;
switch (_that) {
case _RawRecipe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  int type,  bool isVegetarian,  String preparationTime,  String cookingTime,  int nbOfPeople,  List<int> ingredientWithQuantityIds,  String steps,  String source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RawRecipe() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.isVegetarian,_that.preparationTime,_that.cookingTime,_that.nbOfPeople,_that.ingredientWithQuantityIds,_that.steps,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  int type,  bool isVegetarian,  String preparationTime,  String cookingTime,  int nbOfPeople,  List<int> ingredientWithQuantityIds,  String steps,  String source)  $default,) {final _that = this;
switch (_that) {
case _RawRecipe():
return $default(_that.id,_that.name,_that.type,_that.isVegetarian,_that.preparationTime,_that.cookingTime,_that.nbOfPeople,_that.ingredientWithQuantityIds,_that.steps,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  int type,  bool isVegetarian,  String preparationTime,  String cookingTime,  int nbOfPeople,  List<int> ingredientWithQuantityIds,  String steps,  String source)?  $default,) {final _that = this;
switch (_that) {
case _RawRecipe() when $default != null:
return $default(_that.id,_that.name,_that.type,_that.isVegetarian,_that.preparationTime,_that.cookingTime,_that.nbOfPeople,_that.ingredientWithQuantityIds,_that.steps,_that.source);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RawRecipe implements RawRecipe {
  const _RawRecipe({this.id, this.name = 'Sans nom', this.type = 0, this.isVegetarian = false, this.preparationTime = '', this.cookingTime = '', this.nbOfPeople = 4, final  List<int> ingredientWithQuantityIds = const [], this.steps = '', this.source = ''}): _ingredientWithQuantityIds = ingredientWithQuantityIds;
  factory _RawRecipe.fromJson(Map<String, dynamic> json) => _$RawRecipeFromJson(json);

/// e.g. 0
@override final  int? id;
/// e.g. 'Tarte à la tomate'
@override@JsonKey() final  String name;
// e.g. 0,...
@override@JsonKey() final  int type;
@override@JsonKey() final  bool isVegetarian;
/// e.g. '1h'
@override@JsonKey() final  String preparationTime;
/// e.g. '45''
@override@JsonKey() final  String cookingTime;
/// e.g. 4
@override@JsonKey() final  int nbOfPeople;
/// e.g. [1, 323]
 final  List<int> _ingredientWithQuantityIds;
/// e.g. [1, 323]
@override@JsonKey() List<int> get ingredientWithQuantityIds {
  if (_ingredientWithQuantityIds is EqualUnmodifiableListView) return _ingredientWithQuantityIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ingredientWithQuantityIds);
}

/// e.g. 'Prépare la tarte\nCuis la'
@override@JsonKey() final  String steps;
/// e.g https://www.marmiton.org/recettes/recette_pates-carbonara_21229.aspx
@override@JsonKey() final  String source;

/// Create a copy of RawRecipe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RawRecipeCopyWith<_RawRecipe> get copyWith => __$RawRecipeCopyWithImpl<_RawRecipe>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RawRecipeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RawRecipe&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&(identical(other.isVegetarian, isVegetarian) || other.isVegetarian == isVegetarian)&&(identical(other.preparationTime, preparationTime) || other.preparationTime == preparationTime)&&(identical(other.cookingTime, cookingTime) || other.cookingTime == cookingTime)&&(identical(other.nbOfPeople, nbOfPeople) || other.nbOfPeople == nbOfPeople)&&const DeepCollectionEquality().equals(other._ingredientWithQuantityIds, _ingredientWithQuantityIds)&&(identical(other.steps, steps) || other.steps == steps)&&(identical(other.source, source) || other.source == source));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,isVegetarian,preparationTime,cookingTime,nbOfPeople,const DeepCollectionEquality().hash(_ingredientWithQuantityIds),steps,source);

@override
String toString() {
  return 'RawRecipe(id: $id, name: $name, type: $type, isVegetarian: $isVegetarian, preparationTime: $preparationTime, cookingTime: $cookingTime, nbOfPeople: $nbOfPeople, ingredientWithQuantityIds: $ingredientWithQuantityIds, steps: $steps, source: $source)';
}


}

/// @nodoc
abstract mixin class _$RawRecipeCopyWith<$Res> implements $RawRecipeCopyWith<$Res> {
  factory _$RawRecipeCopyWith(_RawRecipe value, $Res Function(_RawRecipe) _then) = __$RawRecipeCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, int type, bool isVegetarian, String preparationTime, String cookingTime, int nbOfPeople, List<int> ingredientWithQuantityIds, String steps, String source
});




}
/// @nodoc
class __$RawRecipeCopyWithImpl<$Res>
    implements _$RawRecipeCopyWith<$Res> {
  __$RawRecipeCopyWithImpl(this._self, this._then);

  final _RawRecipe _self;
  final $Res Function(_RawRecipe) _then;

/// Create a copy of RawRecipe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? type = null,Object? isVegetarian = null,Object? preparationTime = null,Object? cookingTime = null,Object? nbOfPeople = null,Object? ingredientWithQuantityIds = null,Object? steps = null,Object? source = null,}) {
  return _then(_RawRecipe(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as int,isVegetarian: null == isVegetarian ? _self.isVegetarian : isVegetarian // ignore: cast_nullable_to_non_nullable
as bool,preparationTime: null == preparationTime ? _self.preparationTime : preparationTime // ignore: cast_nullable_to_non_nullable
as String,cookingTime: null == cookingTime ? _self.cookingTime : cookingTime // ignore: cast_nullable_to_non_nullable
as String,nbOfPeople: null == nbOfPeople ? _self.nbOfPeople : nbOfPeople // ignore: cast_nullable_to_non_nullable
as int,ingredientWithQuantityIds: null == ingredientWithQuantityIds ? _self._ingredientWithQuantityIds : ingredientWithQuantityIds // ignore: cast_nullable_to_non_nullable
as List<int>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as String,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
