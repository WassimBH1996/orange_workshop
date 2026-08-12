import 'package:flutter/material.dart';
import 'package:orange_workshop/screens/add_bike_screen.dart';
import 'package:orange_workshop/screens/favorites_screen.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.onDataChanged});

  final VoidCallback onDataChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          const Icon(Icons.home, color: Colors.black87),

          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FavoritesScreen(),
                ),
              );
              onDataChanged();
            },
            child: const Icon(Icons.favorite_border, color: Colors.grey),
          ),

          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddBikeScreen()),
              );
              onDataChanged();
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: const BoxDecoration(
                color: Colors.deepOrange,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),

          const Icon(Icons.chat_bubble_outline, color: Colors.grey),
          const Icon(Icons.person_outline, color: Colors.grey),
        ],
      ),
    );
  }
}
