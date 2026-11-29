import 'package:recette/domain/models/recipe/recipe_types.dart';
import 'package:sqflite/sqflite.dart';

import 'database.dart';

class DatabaseRecipeTypesService {
  DatabaseRecipeTypesService({required DatabaseService databaseService}) : _databaseService = databaseService;

  final DatabaseService _databaseService;

  Future<RecipeTypes> insertRecipeType(RecipeTypes recipeType) async {
    Database database = await _databaseService.getDatabase();
    Map<String, Object?> data = Map<String, Object?>.from(recipeType.toJson());
    data.remove('id');
    final id = await database.insert(TableNames.recipeTypes, data);
    return recipeType.copyWith(id: id);
  }

  Future<void> updateRecipeType(RecipeTypes recipeType) async {
    Database database = await _databaseService.getDatabase();
    Map<String, Object> data = Map<String, Object>.from(recipeType.toJson());
    data.remove('id');
    await database.update(TableNames.recipeTypes, data, where: 'id = ?', whereArgs: [recipeType.id!]);
  }

  Future<List<RecipeTypes>> getRecipeTypesList() async {
    Database database = await _databaseService.getDatabase();
    final entries = await database.query(TableNames.recipeTypes);
    return entries.map((element) => RecipeTypes.fromJson(element)).toList();
  }

  Future<void> deleteRecipeType(int id) async {
    Database database = await _databaseService.getDatabase();
    await database.delete(TableNames.recipeTypes, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> close() async {
    await _databaseService.close();
  }
}
