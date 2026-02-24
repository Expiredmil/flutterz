import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/food_menu_screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double _scrollOffset = 0;

  @override
  Widget build(BuildContext context) {
    final bool isAtTop = _scrollOffset <= 20;

    return MaterialApp(
      routes: {
        '/home': (context) => const HomeScreen(),
        '/menu': (context) => const FoodMenuScreen(),
      },
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.amber),
      home: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text("Demo"),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          flexibleSpace: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            color: isAtTop ? Colors.amber : Colors.amber,
          ),
          foregroundColor: Colors.white,
        ),
        // Connect the extracted screen
        body: HomeScreen(
          onScroll: (offset) {
            if ((_scrollOffset <= 20 && offset > 20) ||
                (_scrollOffset > 20 && offset <= 20)) {
              setState(() => _scrollOffset = offset);
            }
          },
        ),
      ),
    );
  }
}
