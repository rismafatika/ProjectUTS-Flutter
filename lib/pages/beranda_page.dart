import 'package:flutter/material.dart';

import '../data/recipe_data.dart';
import '../models/recipe.dart';
import '../widgets/recipe_card.dart';
import 'recipe_search_delegate.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final featured = recipeData[1];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        actions: [
          IconButton(
            tooltip: 'Simpanan Menu',
            onPressed: () =>
                Navigator.pushNamed(context, '/simpanan-menu'),
            icon: const Icon(Icons.bookmark_outline),
          ),
          IconButton(
            tooltip: 'Profil',
            onPressed: () =>
                Navigator.pushNamed(context, '/profil'),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          18,
          6,
          18,
          24,
        ),

        children: [
          const Text(
            'Mau masak apa hari ini?',

            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Color(0xFF241D18),
              height: 1.1,
            ),
          ),

          const SizedBox(height: 12),

          // SEARCH BAR FIX
          TextField(
            readOnly: true,

            onTap: () {
              showSearch(
                context: context,
                delegate: RecipeSearchDelegate(),
              );
            },

            decoration: InputDecoration(
              hintText: 'Cari resep favorit',

              prefixIcon:
                  const Icon(Icons.search),

              suffixIcon: IconButton(
                tooltip: 'Filter',

                onPressed: () =>
                    Navigator.pushNamed(
                  context,
                  '/simpanan-menu',
                ),

                icon: const Icon(Icons.tune),
              ),
            ),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              CategoryPill(
                label: 'Populer',
                selected: true,
                recipe: featured,
              ),

              const SizedBox(width: 8),

              CategoryPill(
                label: 'Cepat',
                recipe: recipeData[2],
              ),

              const SizedBox(width: 8),

              CategoryPill(
                label: 'Tradisional',
                recipe: recipeData.first,
              ),
            ],
          ),

          const SizedBox(height: 20),

          FeaturedRecipeCard(recipe: featured),

          const SizedBox(height: 22),

          Row(
            children: [
              Expanded(
                child: Text(
                  'Resep Pilihan',

                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(
                        fontWeight:
                            FontWeight.w900,
                      ),
                ),
              ),

              TextButton(
                onPressed: () =>
                    Navigator.pushNamed(
                  context,
                  '/simpanan-menu',
                ),

                child:
                    const Text('Simpanan'),
              ),
            ],
          ),

          const SizedBox(height: 8),

          for (final recipe in recipeData)
            RecipeCard(recipe: recipe),
        ],
      ),
    );
  }
}

class CategoryPill extends StatelessWidget {
  const CategoryPill({
    super.key,
    required this.label,
    required this.recipe,
    this.selected = false,
  });

  final String label;
  final Recipe recipe;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius:
          BorderRadius.circular(999),

      onTap: () =>
          Navigator.pushNamed(
        context,
        '/lihat-resep',
        arguments: recipe,
      ),

      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 9,
        ),

        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFD86D22)
              : Colors.white,

          borderRadius:
              BorderRadius.circular(999),
        ),

        child: Text(
          label,

          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF6F6258),

            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class FeaturedRecipeCard
    extends StatelessWidget {
  const FeaturedRecipeCard({
    super.key,
    required this.recipe,
  });

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius:
          BorderRadius.circular(18),

      onTap: () =>
          Navigator.pushNamed(
        context,
        '/lihat-resep',
        arguments: recipe,
      ),

      child: ClipRRect(
        borderRadius:
            BorderRadius.circular(18),

        child: Stack(
          children: [
            Image.network(
              recipe.imageUrl,
              height: 230,
              width: double.infinity,
              fit: BoxFit.cover,

              errorBuilder:
                  (context, error, stackTrace) {
                return Container(
                  height: 230,
                  color:
                      const Color(0xFFFFE2C5),

                  child: const Icon(
                    Icons.restaurant_menu,
                    size: 56,
                    color:
                        Color(0xFFD86D22),
                  ),
                );
              },
            ),

            Container(
              height: 230,

              decoration:
                  const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0x0D000000),
                    Color(0xD9000000),
                  ],

                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            Positioned(
              left: 16,
              right: 16,
              bottom: 16,

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),

                    decoration:
                        BoxDecoration(
                      color:
                          Colors.white.withValues(
                        alpha: 0.92,
                      ),

                      borderRadius:
                          BorderRadius.circular(
                              999),
                    ),

                    child: const Text(
                      'Rekomendasi hari ini',

                      style: TextStyle(
                        color:
                            Color(0xFFD86D22),

                        fontWeight:
                            FontWeight.w900,

                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    recipe.name,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight:
                          FontWeight.w900,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.schedule,
                        color: Colors.white,
                        size: 17,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        recipe.cookTime,

                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(width: 14),

                      const Icon(
                        Icons
                            .local_fire_department,
                        color: Colors.white,
                        size: 17,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        recipe.difficulty,

                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}