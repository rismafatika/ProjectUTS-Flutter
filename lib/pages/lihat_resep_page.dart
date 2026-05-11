import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/recipe_data.dart';
import '../models/recipe.dart';

class LihatResepPage extends StatelessWidget {
  const LihatResepPage({
    super.key,
    required this.recipe,
  });

  final Recipe recipe;

  bool get isSaved =>
      savedRecipes.value.any(
        (item) => item.name == recipe.name,
      );

  void toggleSaved(
    BuildContext context,
  ) {
    final recipes =
        List<Recipe>.from(
      savedRecipes.value,
    );

    final index =
        recipes.indexWhere(
      (item) =>
          item.name == recipe.name,
    );

    if (index >= 0) {
      recipes.removeAt(index);

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Resep dihapus dari simpanan.',
          ),
        ),
      );
    } else {
      recipes.add(recipe);

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Resep berhasil disimpan.',
          ),
        ),
      );
    }

    savedRecipes.value = recipes;
  }

  Future<void> openYoutube(
    BuildContext context,
  ) async {
    final url =
        Uri.parse(recipe.youtubeUrl);

    final opened =
        await launchUrl(
      url,
      mode:
          LaunchMode.externalApplication,
    );

    if (!opened && context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Link YouTube belum bisa dibuka.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(
      BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 310,
            pinned: true,
            title: Text(recipe.name),

            flexibleSpace:
                FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,

                children: [
                  Image.asset(
                    recipe.imageUrl,
                    fit: BoxFit.cover,

                    errorBuilder:
                        (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return Container(
                        color: const Color(
                            0xFFFFE2C5),

                        child:
                            const Icon(
                          Icons
                              .restaurant_menu,

                          color: Color(
                              0xFFD86D22),

                          size: 64,
                        ),
                      );
                    },
                  ),

                  const DecoratedBox(
                    decoration:
                        BoxDecoration(
                      gradient:
                          LinearGradient(
                        colors: [
                          Color(
                              0x00000000),
                          Color(
                              0xCC000000),
                        ],

                        begin: Alignment
                            .topCenter,

                        end: Alignment
                            .bottomCenter,
                      ),
                    ),
                  ),

                  Positioned(
                    left: 18,
                    right: 18,
                    bottom: 22,

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [
                        Text(
                          recipe.region,

                          style:
                              const TextStyle(
                            color: Color(
                                0xFFFFD9B2),

                            fontWeight:
                                FontWeight
                                    .w800,
                          ),
                        ),

                        const SizedBox(
                            height: 6),

                        Text(
                          recipe.name,

                          style:
                              const TextStyle(
                            color:
                                Colors.white,

                            fontSize: 30,

                            fontWeight:
                                FontWeight
                                    .w900,

                            height: 1.05,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverList(
            delegate:
                SliverChildListDelegate(
              [
                Padding(
                  padding:
                      const EdgeInsets
                          .all(18),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [
                      Row(
                        children: [
                          DetailInfoChip(
                            icon: Icons
                                .schedule,

                            title:
                                'Waktu',

                            value: recipe
                                .cookTime,
                          ),

                          const SizedBox(
                              width: 10),

                          DetailInfoChip(
                            icon: Icons
                                .local_fire_department,

                            title:
                                'Level',

                            value: recipe
                                .difficulty,
                          ),
                        ],
                      ),

                      const SizedBox(
                          height: 18),

                      Text(
                        recipe.description,

                        style:
                            const TextStyle(
                          fontSize: 16,
                          height: 1.55,

                          color: Color(
                              0xFF5E5148),
                        ),
                      ),

                      const SizedBox(
                          height: 18),

                      ValueListenableBuilder<
                          List<Recipe>>(
                        valueListenable:
                            savedRecipes,

                        builder:
                            (
                          context,
                          _,
                          __,
                        ) {
                          return FilledButton
                              .icon(
                            onPressed: () =>
                                toggleSaved(
                                    context),

                            icon: Icon(
                              isSaved
                                  ? Icons
                                      .bookmark
                                  : Icons
                                      .bookmark_add_outlined,
                            ),

                            label: Text(
                              isSaved
                                  ? 'Hapus dari Simpanan'
                                  : 'Simpan Resep',
                            ),
                          );
                        },
                      ),

                      const SizedBox(
                          height: 28),

                      const SectionHeader(
                        title: 'Bahan',
                      ),

                      const SizedBox(
                          height: 10),

                      for (final ingredient
                          in recipe
                              .ingredients)
                        IngredientTile(
                          ingredient:
                              ingredient,
                        ),

                      const SizedBox(
                          height: 24),

                      const SectionHeader(
                        title:
                            'Langkah-langkah',
                      ),

                      const SizedBox(
                          height: 10),

                      for (var i = 0;
                          i <
                              recipe.steps
                                  .length;
                          i++)
                        StepTile(
                          number: i + 1,
                          text: recipe
                              .steps[i],
                        ),

                      const SizedBox(
                          height: 24),

                      const SectionHeader(
                        title:
                            'Video Referensi',
                      ),

                      const SizedBox(
                          height: 10),

                      Container(
                        padding:
                            const EdgeInsets
                                .all(14),

                        decoration:
                            BoxDecoration(
                          color:
                              Colors.white,

                          borderRadius:
                              BorderRadius
                                  .circular(
                                      16),
                        ),

                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [
                            FilledButton
                                .icon(
                              onPressed: () =>
                                  openYoutube(
                                      context),

                              icon: const Icon(
                                Icons
                                    .play_circle_outline,
                              ),

                              label: const Text(
                                'Buka di YouTube',
                              ),
                            ),

                            const SizedBox(
                                height: 10),

                            InkWell(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          8),

                              onTap: () =>
                                  openYoutube(
                                      context),

                              child: Padding(
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  vertical: 6,
                                ),

                                child: Text(
                                  recipe
                                      .youtubeUrl,

                                  style:
                                      const TextStyle(
                                    color: Color(
                                        0xFF1565C0),

                                    decoration:
                                        TextDecoration
                                            .underline,

                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DetailInfoChip
    extends StatelessWidget {
  const DetailInfoChip({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding:
            const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(16),
        ),

        child: Row(
          children: [
            Icon(
              icon,
              color:
                  const Color(0xFFD86D22),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [
                  Text(
                    title,

                    style:
                        const TextStyle(
                      color:
                          Color(0xFF8E8177),

                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(
                      height: 2),

                  Text(
                    value,

                    style:
                        const TextStyle(
                      fontWeight:
                          FontWeight.w900,
                    ),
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

class SectionHeader
    extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,

      style: Theme.of(context)
          .textTheme
          .titleLarge
          ?.copyWith(
            fontWeight:
                FontWeight.w900,
          ),
    );
  }
}

class IngredientTile
    extends StatelessWidget {
  const IngredientTile({
    super.key,
    required this.ingredient,
  });

  final String ingredient;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(
        bottom: 9,
      ),

      padding:
          const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(14),
      ),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          const Icon(
            Icons.check_circle,
            size: 19,
            color:
                Color(0xFFD86D22),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(ingredient),
          ),
        ],
      ),
    );
  }
}

class StepTile
    extends StatelessWidget {
  const StepTile({
    super.key,
    required this.number,
    required this.text,
  });

  final int number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:
          const EdgeInsets.only(
        bottom: 12,
      ),

      padding:
          const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(16),
      ),

      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [
          CircleAvatar(
            radius: 16,

            backgroundColor:
                const Color(
                    0xFFFFE2C5),

            child: Text(
              '$number',

              style:
                  const TextStyle(
                color: Color(
                    0xFFD86D22),

                fontWeight:
                    FontWeight
                        .w900,
              ),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              text,

              style:
                  const TextStyle(
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}