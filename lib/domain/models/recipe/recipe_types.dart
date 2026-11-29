import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'recipe_types.freezed.dart';

part 'recipe_types.g.dart';

@freezed
abstract class RecipeTypes with _$RecipeTypes {
  const RecipeTypes._();

  const factory RecipeTypes({int? id, required String name, required int color}) =
  _RecipeTypes;

  factory RecipeTypes.fromJson(Map<String, Object?> json) => _$RecipeTypesFromJson(json);

  CircleAvatar getIcon() {
    return CircleAvatar(backgroundColor: Color(color));
  }
}

Map<String, dynamic> recipeTypeToJson(RecipeTypes type) => type.toJson();