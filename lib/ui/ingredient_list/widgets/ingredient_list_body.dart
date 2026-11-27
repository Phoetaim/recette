import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../domain/models/ingredient/ingredient.dart';
import '../../ingredients_utils/view_model/ingredients_utils_viewmodel.dart';
import '../../ingredients_utils/widgets/ingredient_type_widget.dart';
import '../view_model/ingredient_list_viewmodel.dart';

class IngredientListBody extends StatelessWidget {
  const IngredientListBody({super.key, required this.viewModel});

  final IngredientListViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IngredientSearch(viewModel: viewModel),
        SizedBox(height: 10),
        ListenableBuilder(
          listenable: viewModel,
          builder: (context, child) {
            return Expanded(
              child: ListView.builder(
                scrollDirection: .vertical,
                itemCount: viewModel.filteredIngredients.length,
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: IngredientCard(viewModel: viewModel, ingredient: viewModel.filteredIngredients[index]),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}

class IngredientSearch extends StatefulWidget {
  const IngredientSearch({super.key, required this.viewModel});

  final IngredientListViewModel viewModel;

  @override
  State<IngredientSearch> createState() => _IngredientSearchState();
}

class _IngredientSearchState extends State<IngredientSearch> {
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
                widget.viewModel.setFilteredIngredients(controller.text);
              },
              icon: Icon(Icons.clear),
            ),
        ],
        hintText: 'carottes, navet,...',
        padding: const WidgetStatePropertyAll<EdgeInsets>(EdgeInsets.symmetric(horizontal: 16.0)),
        onChanged: (_) => widget.viewModel.setFilteredIngredients(controller.text),
      ),
    );
  }
}

class IngredientCard extends StatelessWidget {
  const IngredientCard({super.key, required this.viewModel, required this.ingredient});

  final IngredientListViewModel viewModel;
  final Ingredient ingredient;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(ingredient.id!.toString()),
      direction: DismissDirection.endToStart,
      background: Container(color: Colors.red, child: Icon(Icons.delete)),
      onDismissed: (direction) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(
              'Voulez-vous vraiment supprimer l\'ingrédient ${ingredient.name} ? Il sera également supprimé des recettes et différentes listes',
            ),
            actions: <Widget>[
              MaterialButton(
                color: Colors.red,
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).pop();
                },
                child: const Icon(Icons.clear, color: Colors.white),
              ),
              MaterialButton(
                color: Colors.green,
                onPressed: () {
                  viewModel.deleteIngredient.execute(ingredient);
                  Navigator.of(context, rootNavigator: true).pop();
                },
                child: const Icon(Icons.check, color: Colors.white),
              ),
            ],
          ),
        );
      },
      child: Row(
        children: [
          IngredientTypeWidget(
            ingredient: ingredient,
            viewModel: IngredientsUtilsViewModel(ingredientRepository: context.read()),
          ),
          SizedBox(width: 8),
          Text(ingredient.name),
        ],
      ),
    );
  }
}
