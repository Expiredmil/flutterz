import 'package:flutter/material.dart';

class FoodCategoryButton extends StatelessWidget {
  final int index;
  const FoodCategoryButton({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    // Sample data to make it look real
    final List<String> categories = [
      "Burgers", "Pizza", "Drinks", "Dessert", 
      "Salads", "Sushi", "Tacos", "Steak", "Pasta", "Vegan"
    ];
    final String title = categories[index % categories.length];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: InkWell(
        onTap: () {
          print("Tapped on $title");
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          height: 100, // Fixed height for consistency
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            children: [
              // Image / Icon Section
              Container(
                width: 100,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.restaurant, 
                    size: 40, 
                    color: Colors.amber[800]
                  ),
                ),
              ),
              // Text Section
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "12 Items Available",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Arrow Icon
              Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey[400]),
              ),
            ],
          ),
        ),
      ),
    );
  }
}