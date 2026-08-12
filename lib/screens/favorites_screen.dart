import 'package:flutter/material.dart';
import 'package:orange_workshop/data/bike_storage.dart';
import 'package:orange_workshop/models/bike_model.dart';
import 'package:orange_workshop/widgets/bike_widget.dart';
import 'package:orange_workshop/widgets/loading_indicator.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<BikeModel> favoriteBikes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final allBikes = await BikeStorage.loadBikes();
    setState(() {
      favoriteBikes = allBikes.where((bike) => bike.isFavorite).toList();
      isLoading = false;
    });
  }

  Future<void> _toggleFavorite(BikeModel bike) async {
    final allBikes = await BikeStorage.loadBikes();

    for (final b in allBikes) {
      if (b.id == bike.id) {
        b.isFavorite = !b.isFavorite;
      }
    }

    await BikeStorage.saveBikes(allBikes);
    _loadFavorites(); // refresh this screen with the updated list
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EDE7),
      appBar: AppBar(
        title: const Text('My Favorite Bikes'),
        backgroundColor: const Color(0xFFF3EDE7),
        elevation: 0,
      ),
      body: isLoading
          ? const LoadingIndicator()
          : favoriteBikes.isEmpty
          ? const Center(child: Text('No favorite bikes yet'))
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: favoriteBikes.length,
              itemBuilder: (context, index) {
                final bike = favoriteBikes[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    BikeWidget(
                      bike: bike,
                      onFavoriteToggle: () => _toggleFavorite(bike),
                    ),
                    const SizedBox(height: 20),
                  ],
                );
              },
            ),
    );
  }
}
