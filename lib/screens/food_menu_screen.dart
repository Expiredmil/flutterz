import 'package:flutter/material.dart';
import '../widgets/food_category_button.dart';
import '../widgets/restaurant_header.dart';

class FoodMenuScreen extends StatelessWidget {
  const FoodMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Light background for contrast
      // If you want a transparent AppBar that turns grey, use the previous logic here
      // For now, we'll keep it simple to focus on the layout
      appBar: AppBar(
        backgroundColor: Colors.amber,
        elevation: 0,
        // Using a dark icon so it shows up on the light background
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      extendBodyBehindAppBar: true, 
      body: ListView.builder(
        // Remove padding so the header goes all the way up
        padding: EdgeInsets.zero, 
        // 1 Header + 10 Food Categories
        itemCount: 1 + 10, 
        itemBuilder: (context, index) {
          
          // Render Header at Index 0
          if (index == 0) {
            return const RestaurantHeader();
          }

          // Render Buttons at Index 1+
          return FoodCategoryButton(index: index - 1);
        },
      ),
    );
  }
}