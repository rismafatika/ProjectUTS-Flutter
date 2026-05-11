import 'package:flutter/material.dart';

import '../models/recipe.dart';

class RecipeCard
    extends StatelessWidget {
  const RecipeCard({
    super.key,
    required this.recipe,
  });

  final Recipe recipe;

  @override
  Widget build(
      BuildContext context) {
    return Card(
      margin:
          const EdgeInsets.only(
        bottom: 14,
      ),

      child: InkWell(
        borderRadius:
            BorderRadius.circular(
                14),

        onTap: () =>
            Navigator.pushNamed(
          context,
          '/lihat-resep',
          arguments: recipe,
        ),

        child: Padding(
          padding:
              const EdgeInsets.all(
                  12),

          child: Row(
            children: [
              ClipRRect(
                borderRadius:
                    BorderRadius
                        .circular(12),

                child: Image.asset(
                  recipe.imageUrl,

                  width: 96,
                  height: 96,

                  fit: BoxFit.cover,

                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return Container(
                      width: 96,
                      height: 96,

                      color: const Color(
                          0xFFFFE2C5),

                      child:
                          const Icon(
                        Icons
                            .restaurant_menu,

                        color: Color(
                            0xFFD86D22),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(
                  width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [
                    Text(
                      recipe.name,

                      style:
                          const TextStyle(
                        fontWeight:
                            FontWeight
                                .w900,

                        fontSize: 17,

                        color: Color(
                            0xFF241D18),
                      ),
                    ),

                    const SizedBox(
                        height: 5),

                    Text(
                      recipe.region,

                      style:
                          const TextStyle(
                        color: Color(
                            0xFFD86D22),

                        fontWeight:
                            FontWeight
                                .w700,
                      ),
                    ),

                    const SizedBox(
                        height: 8),

                    Row(
                      children: [
                        RecipeMeta(
                          icon: Icons
                              .schedule,

                          label: recipe
                              .cookTime,
                        ),

                        const SizedBox(
                            width: 10),

                        RecipeMeta(
                          icon: Icons
                              .local_fire_department,

                          label: recipe
                              .difficulty,
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.chevron_right,
                color:
                    Color(0xFF8E8177),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RecipeMeta
    extends StatelessWidget {
  const RecipeMeta({
    super.key,
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(
      BuildContext context) {
    return Flexible(
      child: Row(
        mainAxisSize:
            MainAxisSize.min,

        children: [
          Icon(
            icon,
            size: 15,

            color: const Color(
                0xFF8E8177),
          ),

          const SizedBox(width: 4),

          Flexible(
            child: Text(
              label,

              overflow:
                  TextOverflow
                      .ellipsis,

              style:
                  const TextStyle(
                color: Color(
                    0xFF8E8177),

                fontSize: 12,

                fontWeight:
                    FontWeight
                        .w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}