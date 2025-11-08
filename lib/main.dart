import 'package:cleanarchi/core/constants/palette.dart';
import 'package:cleanarchi/core/service_locator.dart';
import 'package:cleanarchi/features/show_news/presentation/pages/home_page.dart';
import 'package:cleanarchi/features/show_news/presentation/pages/news_view_page.dart';
import 'package:cleanarchi/service_locator.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setUpServices();
  runApp(const MyApp());
}

//clean architecture -> use to modularize the code. use to separate as block, useful for team collaboration projects.
//core folder, content of this. use across all the features.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'News App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          secondary: Palette.deepBlue,
        ),
        fontFamily: 'Poppins',
      ),
      home: HomePage(),
    );
  }
}
