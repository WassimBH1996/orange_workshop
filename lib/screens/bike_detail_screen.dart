import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:orange_workshop/models/bike_model.dart';
import 'package:orange_workshop/widgets/bike_image.dart';

class BikeDetailsScreen extends StatelessWidget {
  const BikeDetailsScreen({super.key, required this.bike});

  final BikeModel bike;

  Future<void> _contactOnWhatsApp() async {
    final Uri whatsappUri = Uri.parse(
      'https://wa.me/216${bike.phone}?text=Hi, I\'m interested in the ${bike.name}',
    );

    try {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Could not launch WhatsApp: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFFF3EDE7), elevation: 0),
      backgroundColor: const Color(0xFFF3EDE7),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              BikeImage(
                imageUrl: bike.imageUrl,
                width: double.infinity,
                height: 280,
                borderRadius: 20,
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bike.name,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Text(
                      bike.category.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    Text(
                      '${bike.price} TND',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrange,
                      ),
                    ),
                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _contactOnWhatsApp,
                        icon: const Icon(Icons.chat, color: Colors.white),
                        label: const Text(
                          'Contact on WhatsApp',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
