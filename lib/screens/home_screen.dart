import 'package:flutter/material.dart';
import '../widgets/primary_button.dart';
import '../data/dummy_data.dart';
import './restaurant_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final Function(double)? onScroll;

  const HomeScreen({super.key, this.onScroll});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: NotificationListener<ScrollNotification>(
        onNotification: (notification) {
          // Verify we are dealing with scroll updates
          if (notification is ScrollUpdateNotification) {
            onScroll?.call(notification.metrics.pixels);
          }
          return true;
        },
        child: ListView.builder(
          itemCount: DUMMY_RESTAURANTS.length,
          itemBuilder: (context, index) {
            final restaurant = DUMMY_RESTAURANTS[index];
            return PrimaryButton(
              label: restaurant.name,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        RestaurantDetailScreen(restaurant: restaurant),
                  ),
                );
              },
            ); // Displays "Burger Kingpin"
          },
        ),
      ),
    );
  }
}
