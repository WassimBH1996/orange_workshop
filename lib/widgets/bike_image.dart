import 'dart:io';
import 'package:flutter/material.dart';

// Shows a bike's image no matter where it came from:
// - a bundled asset (e.g. "assets/images/sb160.jpg")
// - a photo taken with the camera or picked from the gallery
//   (a full file path on the phone, e.g. "/data/.../image123.jpg")
class BikeImage extends StatelessWidget {
  const BikeImage({
    super.key,
    required this.imageUrl,
    required this.width,
    required this.height,
    this.borderRadius = 0,
  });

  final String? imageUrl;
  final double width;
  final double height;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final Widget placeholder = Container(
      width: width,
      height: height,
      color: Colors.grey[200],
      child: Icon(Icons.pedal_bike, size: width * 0.35, color: Colors.grey),
    );

    if (imageUrl == null || imageUrl!.isEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: placeholder,
      );
    }

    final bool isAssetImage = imageUrl!.startsWith('assets/');

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: isAssetImage
          ? Image.asset(
              imageUrl!,
              width: width,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => placeholder,
            )
          : Image.file(
              File(imageUrl!),
              width: width,
              height: height,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => placeholder,
            ),
    );
  }
}
