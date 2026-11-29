import 'package:recette/data/repositories/recipe/recipe_repository.dart';
import 'package:recette/data/repositories/shopping_list/shopping_list_repository.dart';
import 'package:recette/data/services/models/raw_recipe.dart';
import 'package:recette/domain/models/ingredient/ingredient_with_quantity.dart';
import 'package:recette/domain/models/recipe/recipe.dart';
import 'package:recette/utils/result.dart';

import 'ingredient_with_quantity.dart';

List nonVegetarian = [2, 3, 4];

class RecipeUtilsUseCase {
  RecipeUtilsUseCase({
    required IngredientWithQuantityUseCase ingredientWithQuantityUseCase,
    required RecipeRepository recipeRepository,
    required ShoppingListRepository shoppingListRepository,
  }) : _ingredientWithQuantityUseCase = ingredientWithQuantityUseCase,
       _recipeRepository = recipeRepository,
       _shoppingListRepository = shoppingListRepository;

  final IngredientWithQuantityUseCase _ingredientWithQuantityUseCase;
  final RecipeRepository _recipeRepository;
  final ShoppingListRepository _shoppingListRepository;

  // PUBLIC
  Future<Recipe> loadRecipe(RawRecipe rawRecipe) async {
    List<Map<String, dynamic>> ingredients = await _loadIngredientsWithQuantity(rawRecipe);
    return convertFromRawRecipe(rawRecipe, ingredients);
  }

  Future<Result<Recipe>> saveRecipe(Recipe formRecipe, Recipe savedRecipe) async {
    final ingredientResult = await _saveIngredients(formRecipe.ingredients);
    switch (ingredientResult) {
      case Ok<List<IngredientWithQuantity>>():
        formRecipe = formRecipe.copyWith(
          ingredients: ingredientResult.value,
          isVegetarian: isRecipeVegetarian(ingredientResult.value),
        );
      case Error<List<IngredientWithQuantity>>():
        return Result.error(ingredientResult.error);
    }
    if (formRecipe.id == null) {
      return await _addRecipe(formRecipe);
    } else {
      return await _updateRecipe(formRecipe, savedRecipe);
    }
  }

  Future<bool> addRecipeToShoppingList(Recipe recipe, int numberOfPeople) async {
    bool error = false;
    for (var ingredient in recipe.ingredients) {
      double newQuantity = ingredient.quantity / recipe.nbOfPeople * numberOfPeople;
      IngredientWithQuantity ingredientToAdd = ingredient.copyWith(quantity: newQuantity.round());
      var result = await _shoppingListRepository.addShoppingIngredient(ingredientToAdd);
      if (result is Error<void>) {
        error = true;
      }
    }
    return error;
  }

  // PRIVATE
  Future<List<Map<String, dynamic>>> _loadIngredientsWithQuantity(RawRecipe rawRecipe) async {
    final result = await _ingredientWithQuantityUseCase.getIngredientWithQuantityByIds(
      rawRecipe.ingredientWithQuantityIds,
    );
    switch (result) {
      case Ok<List<Map<String, dynamic>>>():
        return result.value;
      case Error<List<Map<String, dynamic>>>():
        return <Map<String, dynamic>>[];
    }
  }

  Future<Result<Ingredients>> _saveIngredients(Ingredients ingredients) async {
    Ingredients updatedIngredients = List.from(ingredients);
    for (var ingredient in ingredients) {
      if (ingredient.id! >= 0) {
        continue;
      }
      var result = await _ingredientWithQuantityUseCase.addIngredientWithQuantity(ingredient);
      switch (result) {
        case Ok<IngredientWithQuantity>():
          updatedIngredients.remove(ingredient);
          updatedIngredients.add(result.value);
        case Error<IngredientWithQuantity>():
          return Result.error(RecipeUseCaseError('Could add new Ingredients'));
      }
    }
    return Result.ok(updatedIngredients);
  }

  bool isRecipeVegetarian(Ingredients ingredients) {
    return ingredients.where((ingredient) => nonVegetarian.contains(ingredient.ingredient.type.id)).isEmpty;
  }

  Future<Result<Recipe>> _addRecipe(Recipe newRecipe) async {
    RawRecipe rawRecipe = convertToRawRecipe(newRecipe);
    final result = await _recipeRepository.addRecipe(rawRecipe);
    switch (result) {
      case Ok<RawRecipe>():
        return Result.ok(newRecipe.copyWith(id: result.value.id));
      case Error<RawRecipe>():
        return Result.error(RecipeUseCaseError('Could not create recipe'));
    }
  }

  Future<Result<Recipe>> _updateRecipe(Recipe updatedRecipe, Recipe savedRecipe) async {
    if (updatedRecipe == savedRecipe) {
      return Result.ok(updatedRecipe);
    }
    RawRecipe rawRecipe = convertToRawRecipe(updatedRecipe);
    Result<void> result = await _recipeRepository.updateRecipe(rawRecipe);
    switch (result) {
      case Ok<void>():
        return Result.ok(updatedRecipe);
      case Error<void>():
        return Result.error(RecipeUseCaseError('Could not update recipe'));
    }
  }
}

class RecipeUseCaseError implements Exception {
  String cause;

  RecipeUseCaseError(this.cause);
}
