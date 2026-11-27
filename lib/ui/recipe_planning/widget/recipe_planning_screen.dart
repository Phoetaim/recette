import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:recette/routing/routes.dart';
import 'package:recette/ui/recipe_planning/view_model/recipe_planning_viewmodel.dart';
import 'package:recette/ui/ui_utils/configs.dart';

import 'recipe_planning_body.dart';

class RecipePlanningScreen extends StatefulWidget {
  const RecipePlanningScreen({super.key, required this.viewModel});

  final RecipePlanningViewModel viewModel;

  @override
  State<RecipePlanningScreen> createState() => _RecipePlanningScreenState();
}

class _RecipePlanningScreenState extends State<RecipePlanningScreen> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.addRecipePlanning.addListener(_onResultAddRecipe);
    widget.viewModel.addPlanningsToShoppingList.addListener(_onResultAddRecipeToShoppingList);
  }

  @override
  void didUpdateWidget(covariant RecipePlanningScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    oldWidget.viewModel.addRecipePlanning.removeListener(_onResultAddRecipe);
    widget.viewModel.addRecipePlanning.addListener(_onResultAddRecipe);
    oldWidget.viewModel.addPlanningsToShoppingList.removeListener(_onResultAddRecipeToShoppingList);
    widget.viewModel.addPlanningsToShoppingList.addListener(_onResultAddRecipeToShoppingList);
  }

  @override
  void dispose() {
    widget.viewModel.addRecipePlanning.removeListener(_onResultAddRecipe);
    widget.viewModel.addPlanningsToShoppingList.removeListener(_onResultAddRecipeToShoppingList);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () {
            context.goNamed(Routes.recipePlanning);
          },
          child: Icon(Icons.home),
        ),
        title: const Text('Planning'),
        shadowColor: Colors.black,
        scrolledUnderElevation: 4,
        backgroundColor: theme.colorScheme.primaryContainer,
      ),
      body: ListenableBuilder(
        listenable: widget.viewModel.initViewModel,
        builder: (context, child) {
          if (widget.viewModel.initViewModel.running) {
            return const Center(child: CircularProgressIndicator());
          }

          if (widget.viewModel.initViewModel.error) {
            return TextButton(
              onPressed: widget.viewModel.initViewModel.execute,
              child: Text('Retry?'),
            );
          }
          return child!;
        },
        child: ListenableBuilder(
          listenable: widget.viewModel,
          builder: (context, child) {
            return RecipePlanningBody(viewModel: widget.viewModel);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: widget.viewModel.addPlanningsToShoppingList.execute,
        child: Icon(Icons.add_shopping_cart),
      ),
    );
  }

  void _onResultAddRecipe() {
    if (widget.viewModel.addRecipePlanning.completed) {
      widget.viewModel.addRecipePlanning.clearResult();
    }

    if (widget.viewModel.addRecipePlanning.error) {
      widget.viewModel.addRecipePlanning.clearResult();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Probleme lors de l\'ajout du planning')));
    }
  }

  void _onResultAddRecipeToShoppingList() {
    if (widget.viewModel.addPlanningsToShoppingList.completed) {
      widget.viewModel.addPlanningsToShoppingList.clearResult();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ingrédients ajouté à la liste de courses'),
          duration: snackBarDuration,
        ),
      );
    }

    if (widget.viewModel.addPlanningsToShoppingList.error) {
      widget.viewModel.addPlanningsToShoppingList.clearResult();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Problème lors de l\'ajout du planning à la liste de courses'),
          duration: snackBarDuration,
        ),
      );
    }
  }
}
