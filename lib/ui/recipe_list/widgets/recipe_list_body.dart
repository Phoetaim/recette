import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:recette/data/services/models/raw_recipe.dart';
import 'package:recette/routing/routes.dart';
import 'package:recette/ui/recipe_list/view_model/recipe_list_viewmodel.dart';

import 'recipe_card.dart';

class RecipeListBody extends StatelessWidget {
  const RecipeListBody({super.key, required this.viewModel});

  final RecipeListViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RecipeSearch(viewModel: viewModel),
        SizedBox(height: 10),
        Expanded(
          child: ListView.builder(
            padding: .only(bottom: 70),
            scrollDirection: .vertical,
            itemCount: viewModel.recipes.length,
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  RecipeFullCard(viewModel: viewModel, rawRecipe: viewModel.getRecipeByIndex(index)),
                  Divider(),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class RecipeSearch extends StatefulWidget {
  const RecipeSearch({super.key, required this.viewModel});

  final RecipeListViewModel viewModel;

  @override
  State<RecipeSearch> createState() => _RecipeSearchState();
}

class _RecipeSearchState extends State<RecipeSearch> {
  SearchController controller = SearchController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SearchBar(
        controller: controller,
        leading: Icon(Icons.search),
        trailing: [
          if(controller.text.isNotEmpty)
            IconButton(
            onPressed: () {
              controller.text = '';
              widget.viewModel.setFilteredRecipes(controller.text);
            },
            icon: Icon(Icons.clear),
          ),
        ],
        hintText: 'Salade de pates, Burgers,...',
        padding: const WidgetStatePropertyAll<EdgeInsets>(EdgeInsets.symmetric(horizontal: 16.0)),
        onChanged: (_) => widget.viewModel.setFilteredRecipes(controller.text),
      ),
    );
  }
}

class RecipeFullCard extends StatelessWidget {
  const RecipeFullCard({super.key, required this.viewModel, required this.rawRecipe});

  final RecipeListViewModel viewModel;
  final RawRecipe rawRecipe;

  @override
  Widget build(BuildContext context) {
    Widget childWidget = Row(
      children: [
        Expanded(
          child: TextButton(
            onPressed: () {
              context.pushNamed(Routes.recipeDetail, pathParameters: {'recipeId': rawRecipe.id.toString()});
            },
            onLongPress: () => viewModel.enterSelection(rawRecipe.id!),
            child: RecipeCard(key: Key('recipe${rawRecipe.id!}'), recipe: rawRecipe),
          ),
        ),
        TextButton(
          onPressed: () {
            viewModel.deleteRecipe.execute(rawRecipe.id!);
          },
          child: Icon(Icons.delete),
        ),
      ],
    );

    return ValueListenableBuilder(
      valueListenable: viewModel.isSelecting,
      builder: (context, value, child) {
        if (viewModel.isSelecting.value) {
          return ListenableBuilder(
            listenable: viewModel,
            builder: (context, value) {
              return CheckboxListTile(
                value: viewModel.selectedRecipes.contains(rawRecipe.id),
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (value) => viewModel.updateSelection(rawRecipe.id!),
                title: child,
              );
            },
          );
        } else {
          return child!;
        }
      },
      child: childWidget,
    );
  }
}
