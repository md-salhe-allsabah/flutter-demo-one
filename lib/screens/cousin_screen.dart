import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipie_app/data/app_colors.dart';
import 'package:recipie_app/providers/provider_one.dart';

class CousinScreen extends ConsumerWidget {
  const CousinScreen({required this.cousin, super.key});

  final Map<String, dynamic> cousin;

  // void _saveCousin(Map<String, dynamic> _this, WidgetRef ref) {
  //   var items = ref.read(favoriteCousinDataStateProvider);
  //   ref.read(favoriteCousinDataStateProvider.notifier).state = [
  //     ...items,
  //     _this,
  //   ];
  //   var item = ref.read(favoriteCousinDataStateProvider);
  //   print(item.length);
  // }

  void _toggleFavorite(Map<String, dynamic> item, WidgetRef ref) {
    final currentFavorites = ref.read(favoriteCousinDataStateProvider);

    // Check if item is already in the favorites list based on a unique property like 'title'
    final isAlreadyFavorite = currentFavorites.any(
      (element) => element['title'] == item['title'],
    );

    if (isAlreadyFavorite) {
      // Remove it if it exists
      ref
          .read(favoriteCousinDataStateProvider.notifier)
          .state = currentFavorites
          .where((element) => element['title'] != item['title'])
          .toList();
    } else {
      // Add it if it doesn't exist
      ref.read(favoriteCousinDataStateProvider.notifier).state = [
        ...currentFavorites,
        item,
      ];
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesList = ref.watch(favoriteCousinDataStateProvider);

    // 2. Determine if this specific cousin is currently marked as favorite
    final isFavorite = favoritesList.any(
      (element) => element['title'] == cousin['title'],
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(cousin['title']),
        actions: [
          IconButton(
            onPressed: () {
              // Call the updated toggle function
              _toggleFavorite(cousin, ref);
            },
            // 3. Switch icons and apply colors dynamically based on the state
            icon: Icon(
              isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: isFavorite ? Colors.red : null, 
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Image.network(
                  cousin['imgSrc'],
                  height: 300,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Colors.black87],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Text(
                      cousin['title'],
                      style: GoogleFonts.bricolageGrotesque(
                        color: AppColors.accent,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start, // Align alignments correctly
                children: [
                  // --- Ingredients Header ---
                  Row(
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Ingredients',
                        style: GoogleFonts.bricolageGrotesque(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8.0,
                    runSpacing: 4.0,
                    children: (cousin['ingredients'] as List<dynamic>).map((
                      ingredient,
                    ) {
                      return Chip(
                        label: Text(
                          ingredient.toString(),
                          style: const TextStyle(fontSize: 14),
                        ),
                        backgroundColor: AppColors.cardBackground,
                        side: BorderSide(
                          color: AppColors.primary.withValues(alpha: 0.3),
                        ),
                        labelPadding: const EdgeInsets.symmetric(horizontal: 6),
                        avatar: CircleAvatar(
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.2,
                          ),
                          child: Icon(
                            Icons.check,
                            size: 12,
                            color: AppColors.primary,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.0),
                    child: Divider(thickness: 1),
                  ),

                  // --- Recipe Header ---
                  Row(
                    children: [
                      Icon(Icons.restaurant_rounded, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Text(
                        'Recipe',
                        style: GoogleFonts.bricolageGrotesque(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...cousin['recipe'].asMap().entries.map((entry) {
                    int index = entry.key;
                    String stepText = entry.value.toString();

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primary,
                          radius: 15,
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        title: Text(
                          stepText,
                          style: const TextStyle(fontSize: 15, height: 1.4),
                        ),
                      ),
                    );
                  }).toList(),

                  // --- History Section Below ---
                  if (cousin['history'] != null &&
                      cousin['history'].toString().isNotEmpty) ...[
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.0),
                      child: Divider(thickness: 1),
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons
                              .auto_stories_outlined, // Elegantly represents historical background
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Origin & History',
                          style: GoogleFonts.bricolageGrotesque(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          width: 1,
                        ),
                      ),
                      child: Text(
                        cousin['history'].toString(),
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.5,
                          fontStyle: FontStyle
                              .italic, // Distinguishes narrative details
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
