import 'package:flutter/material.dart';
import '../models/restaurant.dart'; // Import your model

class RestaurantDetailScreen extends StatelessWidget {
  final Restaurant restaurant; // 1. Declare the variable

  // 2. Require it in the constructor
  const RestaurantDetailScreen({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(restaurant.name), // 3. Use the data!
      ),
      body: Column(
        children: [
          // Restaurant Image
          Image.asset(
            restaurant.imageUrl, 
            height: 200, 
            width: double.infinity, 
            fit: BoxFit.cover,
            // fallback if asset is missing (optional safety)
            errorBuilder: (c, e, s) => Container(height: 200, color: Colors.grey), 
          ),
          
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Rating: ${restaurant.rating} ⭐",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text("Delivery: ${restaurant.deliveryTime}"),
                const Divider(),
                const Text("Menu", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
          ),

          // 4. Show the Menu Items for THIS restaurant
          Expanded(
            child: ListView.builder(
              itemCount: restaurant.menu.length,
              itemBuilder: (context, index) {
                final menuItem = restaurant.menu[index];
                return ListTile(
                  leading: CircleAvatar(
                     backgroundImage: AssetImage(menuItem.imageUrl),
                  ),
                  title: Text(menuItem.name),
                  subtitle: Text(menuItem.description),
                  trailing: Text("\$${menuItem.price.toStringAsFixed(2)}"),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}