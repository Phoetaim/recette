// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'raw_recipe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RawRecipe _$RawRecipeFromJson(Map<String, dynamic> json) => _RawRecipe(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String? ?? 'Sans nom',
  type: (json['type'] as num?)?.toInt() ?? 0,
  isVegetarian: json['isVegetarian'] as bool? ?? false,
  preparationTime: json['preparationTime'] as String? ?? '',
  cookingTime: json['cookingTime'] as String? ?? '',
  nbOfPeople: (json['nbOfPeople'] as num?)?.toInt() ?? 4,
  ingredientWithQuantityIds:
      (json['ingredientWithQuantityIds'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  steps: json['steps'] as String? ?? '',
  source: json['source'] as String? ?? '',
);

Map<String, dynamic> _$RawRecipeToJson(_RawRecipe instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'isVegetarian': instance.isVegetarian,
      'preparationTime': instance.preparationTime,
      'cookingTime': instance.cookingTime,
      'nbOfPeople': instance.nbOfPeople,
      'ingredientWithQuantityIds': instance.ingredientWithQuantityIds,
      'steps': instance.steps,
      'source': instance.source,
    };
