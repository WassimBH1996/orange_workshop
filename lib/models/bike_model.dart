class BikeModel {
  // A unique ID for each bike, so we can find the exact same bike again
  // later (for example, to toggle its favorite status).
  final String id;

  final String name;
  final String category;
  final int price;
  final int phone;
  final String? imageUrl;

  bool isFavorite;

  BikeModel({
    String? id,
    required this.name,
    required this.category,
    required this.price,
    required this.phone,
    this.imageUrl,
    this.isFavorite = false,
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'phone': phone,
      'imageUrl': imageUrl,
      'isFavorite': isFavorite,
    };
  }

  factory BikeModel.fromJson(Map<String, dynamic> json) {
    return BikeModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: json['price'],
      phone: json['phone'],
      imageUrl: json['imageUrl'],
      isFavorite: json['isFavorite'] ?? false,
    );
  }
}
