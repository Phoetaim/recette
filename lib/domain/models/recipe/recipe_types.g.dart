// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_types.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RecipeTypes _$RecipeTypesFromJson(Map<String, dynamic> json) => _RecipeTypes(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String,
  color: (json['color'] as num).toInt(),
);

Map<String, dynamic> _$RecipeTypesToJson(_RecipeTypes instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
    };
