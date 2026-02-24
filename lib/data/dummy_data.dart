import '../models/restaurant.dart';
import '../models/menu_item.dart';
import '../models/user.dart';

// 1. Create some Menu Items
final _burger = MenuItem(
  id: 'm1',
  name: 'Classic Cheeseburger',
  description: 'Juicy beef patty with cheddar, lettuce, and tomato.',
  options: List.empty(),
  price: 8.99,
  imageUrl: 'assets/images/burger.png',
  category: 'Burgers',
);

final _pizza = MenuItem(
  id: 'm2',
  name: 'Margherita Pizza',
  description: 'Tomato sauce, mozzarella, and fresh basil.',
  options: List.empty(),
  price: 12.50,
  imageUrl: 'assets/images/pizza.png',
  category: 'Pizza',
);

// 2. Create a Restaurant with those items
final List<Restaurant> DUMMY_RESTAURANTS = [
  Restaurant(
    id: 'r1',
    name: 'Burger Kingpin',
    imageUrl: 'assets/images/restaurant_1.png',
    rating: 4.8,
    deliveryTime: '20-30 min',
    deliveryFee: 2.99,
    tags: ['Burgers', 'Fast Food', 'American'],
    menu: [_burger, _burger], // Just reusing for demo
  ),
  Restaurant(
    id: 'r2',
    name: 'Pizza Palace',
    imageUrl: 'assets/images/restaurant_2.png',
    rating: 4.3,
    deliveryTime: '40-50 min',
    deliveryFee: 1.49,
    tags: ['Pizza', 'Italian'],
    menu: [_pizza],
  ),
];

// 3. Create a Current User
final currentUser = User(
  id: 'u1',
  name: 'Flutter Fan',
  email: 'test@test.com',
  profileImage: 'assets/images/profile.png',
  cart: [_burger], // User has 1 burger in cart
);