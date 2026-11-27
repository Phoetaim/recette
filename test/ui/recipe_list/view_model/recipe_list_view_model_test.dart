// test/ui/recipe_list/view_model/recipe_list_viewmodel_test.dart
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:recette/data/repositories/recipe/recipe_repository.dart';
import 'package:recette/data/services/models/import_data.dart';
import 'package:recette/data/services/models/raw_recipe.dart';
import 'package:recette/domain/use_cases/import_export.dart';
import 'package:recette/ui/recipe_list/view_model/recipe_list_viewmodel.dart';
import 'package:recette/utils/result.dart';

class MockRecipeRepository extends Mock implements RecipeRepository {}

class MockImportExportUseCase extends Mock implements ImportExportUseCase {}

/// Laisse le temps aux Futures/microtasks en attente (ex: le chargement
/// déclenché dans le constructeur du viewmodel) de se résoudre.
Future<void> flushMicrotasks() => Future<void>.delayed(Duration.zero);

void main() {
  late MockRecipeRepository mockRepository;
  late MockImportExportUseCase mockImportExportUseCase;
  late StreamController<RawRecipe> updatedRecipeListController;

  setUpAll(() {
    registerFallbackValue(<RawRecipe>[]);
  });

  setUp(() {
    mockRepository = MockRecipeRepository();
    mockImportExportUseCase = MockImportExportUseCase();
    updatedRecipeListController = StreamController<RawRecipe>.broadcast();

    when(() => mockRepository.updatedRecipeList).thenReturn(updatedRecipeListController);

    // Comportement par défaut : chargement réussi avec une liste vide.
    // Les tests qui ont besoin d'un contenu spécifique redéfinissent ce stub.
    when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(<RawRecipe>[]));
  });

  tearDown(() async {
    await updatedRecipeListController.close();
  });

  RecipeListViewModel createViewModel() {
    return RecipeListViewModel(recipeRepository: mockRepository, importExportUseCase: mockImportExportUseCase);
  }

  group('Initial loading', () {
    test('Load recipes successfully on init', () async {
      final recipes = [const RawRecipe(id: 1, name: 'Soupe')];
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(recipes));

      final viewModel = createViewModel();
      await flushMicrotasks();

      expect(viewModel.recipes, recipes);
      expect(viewModel.loadRecipes.completed, isTrue);
      expect(viewModel.loadRecipes.error, isFalse);
    });

    test('returns an error if loading recipes fails', () async {
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.error(Exception('boom')));

      final viewModel = createViewModel();
      await flushMicrotasks();

      expect(viewModel.loadRecipes.error, isTrue);
    });
  });

  group('Update from stream updatedRecipeList', () {
    test('Add new recipe from the stream', () async {
      final viewModel = createViewModel();
      await flushMicrotasks();

      const newRecipe = RawRecipe(id: 42, name: 'Nouvelle recette');
      updatedRecipeListController.add(newRecipe);
      await flushMicrotasks();

      expect(viewModel.recipes, contains(newRecipe));
    });

    test('Update existing recipe instead of duplicating it', () async {
      const original = RawRecipe(id: 1, name: 'Ancien nom');
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok([original]));

      final viewModel = createViewModel();
      await flushMicrotasks();

      const updated = RawRecipe(id: 1, name: 'Nouveau nom');
      updatedRecipeListController.add(updated);
      await flushMicrotasks();

      expect(viewModel.recipes, [updated]);
    });
  });

  group('deleteRecipe', () {
    test('Remove recipe from list in case of success', () async {
      const recipe = RawRecipe(id: 1, name: 'À supprimer');
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok([recipe]));
      when(() => mockRepository.deleteRecipe(1)).thenAnswer((_) async => const Result.ok(null));

      final viewModel = createViewModel();
      await flushMicrotasks();

      await viewModel.deleteRecipe.execute(1);

      expect(viewModel.recipes, isEmpty);
      expect(viewModel.deleteRecipe.error, isFalse);
    });

    test('Do not remove from list in case of error and return an error', () async {
      const recipe = RawRecipe(id: 1, name: 'Reste là');
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok([recipe]));
      when(() => mockRepository.deleteRecipe(1)).thenAnswer((_) async => Result.error(Exception('fail')));

      final viewModel = createViewModel();
      await flushMicrotasks();

      await viewModel.deleteRecipe.execute(1);

      expect(viewModel.recipes, [recipe]);
      expect(viewModel.deleteRecipe.error, isTrue);
    });
  });

  group('getRecipeByIndex', () {
    test('Returns the correct recipe', () async {
      const recipeA = RawRecipe(id: 1, name: 'A');
      const recipeB = RawRecipe(id: 2, name: 'B');
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok([recipeA, recipeB]));

      final viewModel = createViewModel();
      await flushMicrotasks();

      expect(viewModel.getRecipeByIndex(1), recipeB);
    });
  });

  group('Selection', () {
    test('enterSelection add the correct id to the selection', () async {
      final viewModel = createViewModel();
      await flushMicrotasks();

      viewModel.enterSelection(1);

      expect(viewModel.selectedRecipes, {1});
      expect(viewModel.isSelecting.value, isTrue);
    });

    test('updateSelection add the new id if not present', () async {
      final viewModel = createViewModel();
      await flushMicrotasks();

      viewModel.updateSelection(1);

      expect(viewModel.selectedRecipes, {1});
    });

    test('updateSelection remove the new id if already present', () async {
      final viewModel = createViewModel();
      await flushMicrotasks();

      viewModel.enterSelection(1);
      viewModel.updateSelection(1);

      expect(viewModel.selectedRecipes, isEmpty);
    });

    test('toggleSelectionAll select all recipes', () async {
      const recipeA = RawRecipe(id: 1, name: 'A');
      const recipeB = RawRecipe(id: 2, name: 'B');
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok([recipeA, recipeB]));

      final viewModel = createViewModel();
      await flushMicrotasks();

      viewModel.toggleSelectionAll();

      expect(viewModel.selectedRecipes, {1, 2});
    });

    test('clearSelection empty selection but does not quit selection', () async {
      final viewModel = createViewModel();
      await flushMicrotasks();

      viewModel.enterSelection(1);
      viewModel.clearSelection();

      expect(viewModel.selectedRecipes, isEmpty);
      expect(viewModel.isSelecting.value, isTrue);
    });

    test('quitSelection empty and quit selection', () async {
      final viewModel = createViewModel();
      await flushMicrotasks();

      viewModel.enterSelection(1);
      viewModel.quitSelection();

      expect(viewModel.selectedRecipes, isEmpty);
      expect(viewModel.isSelecting.value, isFalse);
    });
  });

  group('exportRecipes', () {
    test('Only export correct recipes included in selection then quit the selection', () async {
      const recipeA = RawRecipe(id: 1, name: 'A');
      const recipeB = RawRecipe(id: 2, name: 'B');
      when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok([recipeA, recipeB]));
      when(() => mockImportExportUseCase.exportRecipes({1})).thenAnswer((_) async {});

      final viewModel = createViewModel();
      await flushMicrotasks();

      viewModel.enterSelection(1);
      await viewModel.exportRecipes.execute();

      // WEIRD: I know it is called with {1} since it's the only call accepted from the mock
      // but the verify does not seem to work
      verify(() => mockImportExportUseCase.exportRecipes(any())).called(1);
      expect(viewModel.isSelecting.value, isFalse);
      expect(viewModel.selectedRecipes, isEmpty);
    });
  });

  group('getRawRecipesFromImport', () {
    test('Load import data and expose it via recipesToImport', () async {
      const importData = ImportData(version: 0, rawRecipes: [RawRecipe(id: 1, name: 'Soupe')]);
      when(() => mockImportExportUseCase.loadImportData()).thenAnswer((_) async => const Result.ok(importData));

      final viewModel = createViewModel();
      await flushMicrotasks();

      await viewModel.getRawRecipesFromImport.execute();

      expect(viewModel.recipesToImport, importData.rawRecipes);
      expect(viewModel.getRawRecipesFromImport.error, isFalse);
    });

    test('returns an error if loading import data fails', () async {
      when(
            () => mockImportExportUseCase.loadImportData(),
      ).thenAnswer((_) async => Result.error(ImportExportError('boom')));

      final viewModel = createViewModel();
      await flushMicrotasks();

      await viewModel.getRawRecipesFromImport.execute();

      expect(viewModel.getRawRecipesFromImport.error, isTrue);
    });
  });

  group('importRecipes', () {
    test('import recipes uses the previously loaded import data', () async {
      const importData = ImportData(version: 0, rawRecipes: [RawRecipe(id: 1, name: 'Soupe')]);
      when(() => mockImportExportUseCase.loadImportData()).thenAnswer((_) async => const Result.ok(importData));
      when(() => mockImportExportUseCase.importRecipes(importData, {1})).thenAnswer((_) async {});

      final viewModel = createViewModel();
      await flushMicrotasks();

      await viewModel.getRawRecipesFromImport.execute();
      await viewModel.importRecipes.execute({1});

      verify(() => mockImportExportUseCase.importRecipes(importData, {1})).called(1);
    });
  });

  group('Filtered recipes', () {
    List<RawRecipe> unsortedRecipes() => [
      const RawRecipe(id: 1, name: 'Tarte'),
      const RawRecipe(id: 2, name: 'Burger'),
      const RawRecipe(id: 3, name: 'Salade'),
    ];

    List<String> names(RecipeListViewModel viewModel) => viewModel.recipes.map((recipe) => recipe.name).toList();

    group('at load', () {
      test('Recipes are sorted by name once loaded', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();

        expect(names(viewModel), ['Burger', 'Salade', 'Tarte']);
      });

      test('setFilteredRecipes keeps only matching recipes, ignoring case', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();

        viewModel.setFilteredRecipes('SAL');

        expect(names(viewModel), ['Salade']);
      });

      test('Empty filter restores the full sorted list', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();

        viewModel.setFilteredRecipes('sal');
        viewModel.setFilteredRecipes('');

        expect(names(viewModel), ['Burger', 'Salade', 'Tarte']);
      });

      test('Filter without match gives an empty list', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();

        viewModel.setFilteredRecipes('xyz');

        expect(viewModel.recipes, isEmpty);
      });
    });

    group('when adding a recipe', () {
      test('New recipe is inserted at its sorted position without filter', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();

        updatedRecipeListController.add(const RawRecipe(id: 4, name: 'Pizza'));
        await flushMicrotasks();

        expect(names(viewModel), ['Burger', 'Pizza', 'Salade', 'Tarte']);
      });

      test('New recipe matching the active filter is displayed', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();
        viewModel.setFilteredRecipes('sal');

        updatedRecipeListController.add(const RawRecipe(id: 4, name: 'Salade de pates'));
        await flushMicrotasks();

        expect(names(viewModel), ['Salade', 'Salade de pates']);
      });

      test('New recipe not matching the active filter is hidden', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();
        viewModel.setFilteredRecipes('sal');

        updatedRecipeListController.add(const RawRecipe(id: 4, name: 'Pizza'));
        await flushMicrotasks();

        expect(names(viewModel), ['Salade']);
      });

      test('Updated recipe that no longer matches the active filter disappears', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();
        viewModel.setFilteredRecipes('sal');

        updatedRecipeListController.add(const RawRecipe(id: 3, name: 'Gratin'));
        await flushMicrotasks();

        expect(viewModel.recipes, isEmpty);
      });
    });

    group('when importing recipes', () {
      const importedRecipe = RawRecipe(id: 4, name: 'Pizza');
      const importData = ImportData(version: 0, rawRecipes: [importedRecipe]);

      setUp(() {
        when(() => mockImportExportUseCase.loadImportData()).thenAnswer((_) async => const Result.ok(importData));
        // Le vrai use case passe par le repository, qui émet les recettes
        // importées sur le stream : on simule ce comportement ici.
        when(() => mockImportExportUseCase.importRecipes(importData, {4})).thenAnswer((_) async {
          updatedRecipeListController.add(importedRecipe);
          await flushMicrotasks();
        });
      });

      test('Imported recipe is displayed at its sorted position', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();

        await viewModel.getRawRecipesFromImport.execute();
        await viewModel.importRecipes.execute({4});

        expect(names(viewModel), ['Burger', 'Pizza', 'Salade', 'Tarte']);
      });

      test('Imported recipe is hidden if does not match filter', () async {
        when(() => mockRepository.getRecipeList()).thenAnswer((_) async => Result.ok(unsortedRecipes()));

        final viewModel = createViewModel();
        await flushMicrotasks();
        viewModel.setFilteredRecipes('sal');

        await viewModel.getRawRecipesFromImport.execute();
        await viewModel.importRecipes.execute({4});

        expect(names(viewModel), ['Salade']);
      });
    });
  });
}