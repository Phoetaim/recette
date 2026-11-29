import 'package:flutter/material.dart';
import 'package:recette/data/services/models/raw_recipe.dart';
import 'package:recette/domain/models/recipe/recipe.dart';

class RecipeDetailCard extends StatelessWidget {
  const RecipeDetailCard({super.key, required this.recipe});

  final RawRecipe recipe;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 10, child: Text(recipe.name),),
        IconRow(icon: Icons.group, label: recipe.nbOfPeople.toString()),
        Row(
            children: [
              Column(
                children: [
                  IconRow(icon: Icons.timer_outlined, label: recipe.preparationTime),
                  IconRow(icon: Icons.thermostat, label: recipe.cookingTime),
                ],
              ),
            ],
          ),
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: getVegetarianCircle(recipe.isVegetarian, context),
        ),
      ],
    );
  }
}

class IconRow extends StatelessWidget {
  const IconRow({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(children: [Icon(icon), SizedBox(width: 3), SizedBox(width: 40, child: Text(label, overflow: TextOverflow.ellipsis,))]);
  }
}
