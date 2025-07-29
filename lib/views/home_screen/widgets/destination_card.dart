import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../models/destination_model.dart';
import '../../../constants/app_colors.dart';
import '../../../constants/app_text_styles.dart';

class DestinationCard extends StatelessWidget {
  final Destination destination;
  const DestinationCard({required this.destination});

  Widget _safeImage(String? path, double width, double height) {
    if (path == null || path.isEmpty) {
      return Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: const Center(child: Icon(Icons.landscape, size: 40)),
      );
    }

    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: const Center(child: Icon(Icons.broken_image, size: 40)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey[300]!, width: 1.5),
      ),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12.r),
            child: _safeImage(destination.image, double.infinity, double.infinity),
          ),
          Padding(
            padding: EdgeInsets.all(13.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AutoSizeText(
                  destination.name,
                  maxLines: 1,
                  style: AppTextStyles.cardTitle,
                ),
                AutoSizeText(
                  destination.data,
                  maxLines: 1,
                  style: AppTextStyles.cardSubtitle,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}