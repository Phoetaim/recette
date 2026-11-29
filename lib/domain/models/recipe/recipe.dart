import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:recette/data/services/models/raw_recipe.dart';
import 'package:recette/domain/models/ingredient/ingredient_with_quantity.dart';
import 'package:recette/domain/models/recipe/recipe_types.dart';

part 'recipe.freezed.dart';
part 'recipe.g.dart';

@freezed
abstract class Recipe with _$Recipe {
  const factory Recipe({
    /// e.g. 0
    int? id,

    /// e.g. 'Tarte à la tomate'
    @Default('Sans nom') String name,

    // e.g. 0,...
    @Default(RecipeTypes(id: 2, name: 'main', color: 0)) RecipeTypes type,

    @Default(false) bool isVegetarian,

    /// e.g. '1h'
    @Default('') String preparationTime,

    /// e.g. '45''
    @Default('') String cookingTime,

    /// e.g. 4
    @Default(4) int nbOfPeople,

    @JsonKey(toJson: ingredientWithQuantitiesToJson, fromJson: ingredientWithQuantitiesFromJson)
    @Default([])
    List<IngredientWithQuantity> ingredients,

    /// e.g. 'Prépare la tarte\nCuis la'
    @Default('') String steps,

    @Default('') String source,
  }) = _Recipe;

  factory Recipe.fromJson(Map<String, Object?> json) => _$RecipeFromJson(json);
}

RawRecipe convertToRawRecipe(Recipe recipe) {
  return RawRecipe(
    id: recipe.id,
    name: recipe.name,
    type: recipe.type.id!,
    isVegetarian: recipe.isVegetarian,
    preparationTime: recipe.preparationTime,
    cookingTime: recipe.cookingTime,
    nbOfPeople: recipe.nbOfPeople,
    ingredientWithQuantityIds: recipe.ingredients.map((ingredient) => ingredient.id!).toList(),
    steps: recipe.steps,
    source: recipe.source,
  );

}

Recipe convertFromRawRecipe(RawRecipe rawRecipe, List<Map<String, dynamic>> ingredients) {
  var jsonRawRecipe = rawRecipe.toJson();
  jsonRawRecipe.remove('ingredientWithQuantityIds');
  jsonRawRecipe.remove('type');
  jsonRawRecipe['ingredients'] = ingredients;
  return Recipe.fromJson(jsonRawRecipe);
}

CircleAvatar getVegetarianCircle(bool isVegetarian, BuildContext context) {
  final theme = Theme.of(context).colorScheme;
  var color = isVegetarian ? Colors.lightGreen.shade200: theme.primaryContainer;
  return CircleAvatar(backgroundColor: color, radius: 16,);
}