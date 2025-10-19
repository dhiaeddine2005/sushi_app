import 'package:flutter/material.dart';
import 'package:food_app/classes/MenuItem.dart';
import 'package:food_app/classes/RestaurantDetail.dart';
import 'package:food_app/classes/SushiRestaurant.dart';

final List<String> categories = [
  "Nigiri",
  "Maki",
  "Bento",
  "Sashimi",
  "Temaki"
];
final List<Map<String, dynamic>> sushiCategories = [
  {'name': 'Nigiri', 'icon': 'lib/assets/Nigiri.png'},
  {'name': 'Sashimi', 'icon': 'lib/assets/Sashimi.png'},
  {'name': 'Bento', 'icon': 'lib/assets/Bento.png'},
  {'name': 'Maki', 'icon': 'lib/assets/Maki.png'},
];
final List<SushiRestaurant> exploreSushi = [
  SushiRestaurant(
      name: 'Sakura Sushi',
      rating: 4.8,
      reviews: 1200,
      deliveryTime: '25 mins',
      image: 'lib/assets/card1.png',
      description: 'Authentic sushi experience',
      tags: [
        'Japanese',
        'Sushi',
        'Sea food',
        'Ramen'
      ],
      menuItems: [
        MenuItem(
          name: 'Salmon Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card5.png',
        ),
        MenuItem(
          name: 'Maki Roll',
          price: 10.00,
          image: 'lib/assets/card6.png',
        ),
        MenuItem(
          name: 'Tuna Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card7.png',
        ),
        MenuItem(
          name: 'Eel Sushi',
          price: 13.00,
          image: 'lib/assets/card8.png',
        ),
      ]),
  SushiRestaurant(
      name: 'Tokyo Delights',
      rating: 4.5,
      reviews: 980,
      deliveryTime: '30 mins',
      image: 'lib/assets/card2.png',
      description: 'Authentic sushi experience',
      tags: [
        'Japanese',
        'Sushi',
        'Sea food',
        'Ramen'
      ],
      menuItems: [
        MenuItem(
          name: 'Salmon Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card5.png',
        ),
        MenuItem(
          name: 'Maki Roll',
          price: 10.00,
          image: 'lib/assets/card6.png',
        ),
        MenuItem(
          name: 'Tuna Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card7.png',
        ),
        MenuItem(
          name: 'Eel Sushi',
          price: 13.00,
          image: 'lib/assets/card8.png',
        ),
      ]),
  SushiRestaurant(
      name: 'Sushi World',
      rating: 4.5,
      reviews: 870,
      deliveryTime: '32 mins',
      image: 'lib/assets/card3.png',
      description: 'Authentic sushi experience',
      tags: [
        'Japanese',
        'Sushi',
        'Sea food',
        'Ramen'
      ],
      menuItems: [
        MenuItem(
          name: 'Salmon Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card5.png',
        ),
        MenuItem(
          name: 'Maki Roll',
          price: 10.00,
          image: 'lib/assets/card6.png',
        ),
        MenuItem(
          name: 'Tuna Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card7.png',
        ),
        MenuItem(
          name: 'Eel Sushi',
          price: 13.00,
          image: 'lib/assets/card8.png',
        ),
      ]),
  SushiRestaurant(
      name: 'Sushi Express',
      rating: 4.2,
      reviews: 650,
      deliveryTime: '34 mins',
      image: 'lib/assets/card4.png',
      description: 'Authentic sushi experience',
      tags: [
        'Japanese',
        'Sushi',
        'Sea food',
        'Ramen'
      ],
      menuItems: [
        MenuItem(
          name: 'Salmon Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card5.png',
        ),
        MenuItem(
          name: 'Maki Roll',
          price: 10.00,
          image: 'lib/assets/card6.png',
        ),
        MenuItem(
          name: 'Tuna Nigiri Set',
          price: 12.50,
          image: 'lib/assets/card7.png',
        ),
        MenuItem(
          name: 'Eel Sushi',
          price: 13.00,
          image: 'lib/assets/card8.png',
        ),
      ]),
];
final List<notific> mynotif = [
  notific(
    descrip: "Alexei just picked up your sushi from Sakura Sushi 🛵", 
    titre: "Your order is on the way!", 
    noticon: Icons.delivery_dining, 
    time: "5 min"),
      notific(
    descrip: "Today only! Treat yourself to fresh salmon nigiri 🍣", 
    titre: "Get 20% off Nigiri sets today only", 
    noticon: Icons.delivery_dining, 
    time: "1h"),
      notific(
    descrip: "You earned a \$5 voucher from your last order. Apply at checkout!", 
    titre: "Voucher Earned", 
    noticon: Icons.local_activity, 
    time: "2h"),
      notific(
    descrip: "Enjoy your meal! Don’t forget to rate Sakura Sushi ⭐", 
    titre: "Order Delivered", 
    noticon: Icons.access_time_filled, 
    time: "4h"),
      notific(
    descrip: "Tokyo Delights is getting popular,  100+ orders this week!", 
    titre: "Trending Near You", 
    noticon: Icons.local_fire_department, 
    time: "8h"),
];
