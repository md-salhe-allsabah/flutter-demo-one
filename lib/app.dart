import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:recipie_app/providers/provider_one.dart';
import 'package:recipie_app/screens/home_screen.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      home: HomeScreen(title: 'DOOFIE', currentList: dummyDataStateProvider),
    );
  }
}