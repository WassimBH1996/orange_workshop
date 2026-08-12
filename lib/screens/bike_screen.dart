import 'package:flutter/material.dart';
import 'package:orange_workshop/data/bike_storage.dart';
import 'package:orange_workshop/models/bike_model.dart';
import 'package:orange_workshop/widgets/bike_widget.dart';
import 'package:orange_workshop/widgets/bottom_nav_bar.dart';
import 'package:orange_workshop/widgets/loading_indicator.dart';

class BikeScreen extends StatefulWidget {
  const BikeScreen({super.key});

  @override
  State<BikeScreen> createState() => _BikeScreenState();
}

class _BikeScreenState extends State<BikeScreen> {
  List<BikeModel> allBikes = [];
  bool isLoading = true;

  String searchQuery = '';

  String selectedCategory = 'ALL';

  final List<String> categories = [
    'ALL',
    'Roadbike',
    'Mountain',
    'Urban',
    'Kids',
    'BMX',
    'Gravel',
    'Downhill',
    'Enduro',
  ];

  @override
  void initState() {
    super.initState();
    _loadBikes();
  }

  Future<void> _loadBikes() async {
    final bikes = await BikeStorage.loadBikes();
    setState(() {
      allBikes = bikes;
      isLoading = false;
    });
  }

  List<BikeModel> get filteredBikes {
    return allBikes.where((bike) {
      final matchesCategory =
          selectedCategory == 'ALL' ||
          bike.category.toLowerCase() == selectedCategory.toLowerCase();

      final matchesSearch = bike.name.toLowerCase().contains(
        searchQuery.toLowerCase(),
      );

      return matchesCategory && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  _buildSearchBar(),
                  const SizedBox(height: 25),
                  const Text(
                    'Categories',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 15),
                  _buildCategoryTabs(),
                ],
              ),
            ),
            Expanded(
              child: isLoading
                  ? const LoadingIndicator()
                  : filteredBikes.isEmpty
                  ? const Center(child: Text('No bikes found'))
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: filteredBikes.length,
                      itemBuilder: (context, index) {
                        final bike = filteredBikes[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 20),
                            BikeWidget(
                              bike: bike,
                              onFavoriteToggle: () {
                                setState(() {
                                  bike.isFavorite = !bike.isFavorite;
                                });
                                BikeStorage.saveBikes(allBikes);
                              },
                            ),
                            const SizedBox(height: 20),
                          ],
                        );
                      },
                    ),
            ),
            BottomNavBar(onDataChanged: _loadBikes),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: const InputDecoration(
                hintText: 'Find your dream bike here ...',
                border: InputBorder.none,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.deepOrange,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.search, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: 35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final String category = categories[index];
          final bool isSelected = category == selectedCategory;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 20),
              alignment: Alignment.center,
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? Colors.deepOrange : Colors.grey,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
