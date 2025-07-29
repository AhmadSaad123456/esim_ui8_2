// utils/image_utils.dart
import 'package:flutter/material.dart';

class ImageUtils {
  static Widget safeImage(
      String? path,
      double width,
      double height, {
        IconData fallbackIcon = Icons.broken_image,
        double iconSize = 24,
      }) {
    if (path == null || path.isEmpty) {
      return Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: Center(child: Icon(fallbackIcon, size: iconSize)),
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: Center(child: Icon(fallbackIcon, size: iconSize)),
      ),
    );
  }
}