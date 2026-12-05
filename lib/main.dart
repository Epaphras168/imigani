import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'screens/cover_screen.dart';
import 'state/story_store.dart';
import 'theme.dart';

void main() {
  runApp(const ImiganiApp());
}

class ImiganiApp extends StatelessWidget {
  const ImiganiApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider makes one shared StoryStore available to every
    // screen below it in the tree, via context.watch<StoryStore>() /
    // context.read<StoryStore>().
    return ChangeNotifierProvider(
      create: (_) => StoryStore(),
      child: MaterialApp(
        title: 'Imigani',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.dusk,
          colorScheme: ColorScheme.fromSeed(
            brightness: Brightness.dark,
            seedColor: AppColors.ember,
            surface: AppColors.dusk,
          ),
          splashFactory: NoSplash.splashFactory,
          highlightColor: Colors.transparent,
        ),
        home: const CoverScreen(),
      ),
    );
  }
}
