import 'package:flutter/material.dart';

import '../data/recipe_data.dart';
import 'lihat_resep_page.dart';

class RecipeSearchDelegate
    extends SearchDelegate {

  @override
  Widget buildSuggestions(
      BuildContext context) {
    return _buildList(context);
  }

  @override
  Widget buildResults(
      BuildContext context) {
    return _buildList(context);
  }

  Widget _buildList(
      BuildContext context) {

    final results =
        recipeData.where((recipe) {
      return recipe.name
              .toLowerCase()
              .contains(
                query.toLowerCase(),
              ) ||
          recipe.region
              .toLowerCase()
              .contains(
                query.toLowerCase(),
              );
    }).toList();

    if (results.isEmpty) {
      return const Center(
        child: Text(
          'Menu tidak ditemukan 😢',
        ),
      );
    }

    return ListView.builder(
      itemCount: results.length,

      itemBuilder: (context, index) {
        final recipe =
            results[index];

        return ListTile(
          leading: Image.asset(
            recipe.imageUrl,
            width: 60,
            fit: BoxFit.cover,
          ),

          title: Text(recipe.name),

          subtitle:
              Text(recipe.region),

          onTap: () {
            close(context, null);

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (_) =>
                    LihatResepPage(
                  recipe: recipe,
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  List<Widget>? buildActions(
      BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },

        icon: const Icon(
          Icons.clear,
        ),
      ),
    ];
  }

  @override
  Widget? buildLeading(
      BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },

      icon: const Icon(
        Icons.arrow_back,
      ),
    );
  }
}