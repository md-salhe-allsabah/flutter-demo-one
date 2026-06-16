import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipie_app/data/Dummy_data_one.dart';
import 'package:recipie_app/data/app_colors.dart';
import 'package:recipie_app/providers/provider_one.dart';
import 'package:recipie_app/screens/cousin_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({required this.currentList, required this.title, super.key});

  final String title;
  final StateProvider<List<Map<String, dynamic>>> currentList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var items = ref.watch(currentList);

    final double screenWidth = MediaQuery.of(context).size.width;
    int crossAxisCount = 1;
    if (screenWidth >= 900) {
      crossAxisCount = 3; // Web or large tablets
    } else if (screenWidth >= 600) {
      crossAxisCount = 2; // Mini tablets or landscape phones
    }

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, // Removes default status bar padding
          children: [
            // --- Drawer Header ---
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Colors.orange, // Use your AppColors.primary here
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.restaurant,
                      color: AppColors.primary,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Recipe Book',
                    style: GoogleFonts.bricolageGrotesque(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // --- Drawer Item 1: Home ---
            ListTile(
              leading: const Icon(Icons.home_rounded),
              title: const Text('Home Screen'),
              onTap: () {
                // 1. Close the drawer first
                Navigator.pop(context);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomeScreen(
                      currentList: dummyDataStateProvider,
                      title: "DOOFIE",
                    ),
                  ),
                );
              },
            ),

            // --- Drawer Item 2: Favorites ---
            ListTile(
              leading: const Icon(Icons.favorite_rounded, color: Colors.red),
              title: const Text('Favorites'),
              onTap: () {
                // 1. Close the drawer
                Navigator.pop(context);
                // 2. Navigate to your Favorites Screen
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomeScreen(
                      currentList: favoriteCousinDataStateProvider,
                      title: 'favorite Foods',
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      // Fix: Handled conditional body rendering using a ternary operator
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.no_food,
                    color: AppColors.primary,
                    size: 64,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "No Food Here, sorry...",
                    style: GoogleFonts.bricolageGrotesque(
                      color: AppColors.textSecondary,
                      fontSize: 16,
                    ),
                  )
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(8),
              child: GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: crossAxisCount == 1 ? 1.15 : 0.85,
                ),
                children: [
                  for (var item in items)
                    InkWell(
                      onTap: () {
                        final route = MaterialPageRoute(
                          builder: (ctx) {
                            return CousinScreen(cousin: item);
                          },
                        );
                        Navigator.push(context, route);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.primary, width: 2),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              clipBehavior: Clip.antiAlias,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(14),
                              ),
                              child: Stack(
                                children: [
                                  Image.network(
                                    item['imgSrc'],
                                    height: 160,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    left: 0,
                                    right: 0,
                                    child: Container(
                                      padding: const EdgeInsets.only(
                                        top: 8,
                                        bottom: 4,
                                        left: 4,
                                        right: 8,
                                      ),
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.transparent,
                                            Colors.black87,
                                          ],
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                        ),
                                      ),
                                      child: Text(
                                        '₹ ${item['price'].toString()}',
                                        style: GoogleFonts.bricolageGrotesque(
                                          color: const Color.fromARGB(
                                            255,
                                            87,
                                            233,
                                            131,
                                          ),
                                          fontWeight: FontWeight.w400,
                                          fontSize: 16,
                                        ),
                                        textAlign: TextAlign.right,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${item['title']}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.bricolageGrotesque(
                                      color: AppColors.textPrimary,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: -0.5,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    '${item['history']}',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: AppColors.textPrimary.withValues(
                                        alpha: 0.6,
                                      ),
                                      fontSize: 14,
                                      height: 1.3,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.cardBackground,
        onPressed: () {
          final itemsList = ref.read(dummyDataStateProvider);
          final randomIndex = Random().nextInt(DummyDataOne.data_1.length);
          final newItem = DummyDataOne.data_1[randomIndex];
          ref.read(dummyDataStateProvider.notifier).state = [...itemsList, newItem];
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}