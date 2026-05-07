import 'package:flutter/material.dart';

import '../data/recipe_data.dart';
import '../models/recipe.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // BACKGROUND
          Image.network(
            recipeData.first.imageUrl,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          // OVERLAY
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0x33000000),
                  Color(0x66000000),
                  Color(0xF2241D18),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(22),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  // SEARCH BAR
                  GestureDetector(
                    onTap: () {
                      showSearch(
                        context: context,
                        delegate:
                            RecipeSearchDelegate(),
                      );
                    },

                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),

                      decoration: BoxDecoration(
                        color:
                            Colors.white.withValues(
                          alpha: 0.15,
                        ),

                        borderRadius:
                            BorderRadius.circular(
                                18),
                      ),

                      child: const Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: Colors.white,
                          ),

                          SizedBox(width: 10),

                          Text(
                            'Cari resep favorit...',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withValues(
                        alpha: 0.18,
                      ),

                      borderRadius:
                          BorderRadius.circular(
                              999),

                      border: Border.all(
                        color: Colors.white24,
                      ),
                    ),

                    child: const Text(
                      'Dapur Indonesia',

                      style: TextStyle(
                        color: Colors.white,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    'Resep Nusantara',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight:
                          FontWeight.w900,
                      height: 1.05,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Masak menu rumahan dengan resep pilihan, bahan jelas, langkah rapi, dan video referensi.',

                    style: TextStyle(
                      color: Color(0xFFEFE7DE),
                      fontSize: 16,
                      height: 1.45,
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Row(
                    children: [
                      HomeStat(
                        icon:
                            Icons.restaurant_menu,
                        label: '3 Resep',
                      ),

                      SizedBox(width: 10),

                      HomeStat(
                        icon:
                            Icons.play_circle_outline,
                        label: 'Video',
                      ),

                      SizedBox(width: 10),

                      HomeStat(
                        icon:
                            Icons.bookmark_outline,
                        label: 'Simpan',
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,

                    child: FilledButton.icon(
                      onPressed: () =>
                          Navigator.pushNamed(
                        context,
                        '/login',
                      ),

                      icon:
                          const Icon(Icons.login),

                      label:
                          const Text('Mulai Masak'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// SEARCH
class RecipeSearchDelegate
    extends SearchDelegate {
  @override
  List<Widget>? buildActions(
      BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = '';
        },

        icon: const Icon(Icons.clear),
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

      icon: const Icon(Icons.arrow_back),
    );
  }

  // HASIL SEARCH
  @override
  Widget buildResults(
      BuildContext context) {
    // BELUM NGETIK
    if (query.isEmpty) {
      return const Center(
        child: Text(
          'Cari resep favoritmu 🍜',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    final results = recipeData.where(
      (recipe) {
        return recipe.name
                .toLowerCase()
                .contains(
                    query.toLowerCase()) ||
            recipe.region
                .toLowerCase()
                .contains(
                    query.toLowerCase());
      },
    ).toList();

    // TIDAK ADA HASIL
    if (results.isEmpty) {
      return const Center(
        child: Text(
          'Menu tidak ditemukan 😢',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: results.length,

      itemBuilder: (context, index) {
        final recipe = results[index];

        return ListTile(
          leading: Image.network(
            recipe.imageUrl,
            width: 60,
            fit: BoxFit.cover,
          ),

          title: Text(recipe.name),

          subtitle: Text(recipe.region),
        );
      },
    );
  }

  // SUGGESTION SEARCH
  @override
  Widget buildSuggestions(
      BuildContext context) {
    // BELUM NGETIK
    if (query.isEmpty) {
      return const Center(
        child: Text(
          'Cari menu nusantara 🍜',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    final suggestions = recipeData.where(
      (recipe) {
        return recipe.name
                .toLowerCase()
                .contains(
                    query.toLowerCase()) ||
            recipe.region
                .toLowerCase()
                .contains(
                    query.toLowerCase());
      },
    ).toList();

    // TIDAK ADA HASIL
    if (suggestions.isEmpty) {
      return const Center(
        child: Text(
          'Menu tidak ditemukan 😢',
          style: TextStyle(fontSize: 18),
        ),
      );
    }

    return ListView.builder(
      itemCount: suggestions.length,

      itemBuilder: (context, index) {
        final recipe = suggestions[index];

        return ListTile(
          leading: Image.network(
            recipe.imageUrl,
            width: 60,
            fit: BoxFit.cover,
          ),

          title: Text(recipe.name),

          subtitle: Text(recipe.region),

          onTap: () {
            close(context, recipe);
          },
        );
      },
    );
  }
}

// STAT
class HomeStat extends StatelessWidget {
  const HomeStat({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 12,
        ),

        decoration: BoxDecoration(
          color: Colors.white.withValues(
            alpha: 0.12,
          ),

          borderRadius:
              BorderRadius.circular(14),

          border: Border.all(
            color: Colors.white24,
          ),
        ),

        child: Column(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 22,
            ),

            const SizedBox(height: 6),

            Text(
              label,
              textAlign: TextAlign.center,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}