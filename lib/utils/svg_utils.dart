// utils/svg_utils.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgUtils {
  static Widget safeSvg(
      String path,
      double width,
      double height, {
        IconData fallbackIcon = Icons.error,
        double iconSize = 24,
      }) {
    if (path.isEmpty) {
      return Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: Icon(fallbackIcon, size: iconSize),
      );
    }

    return SvgPicture.asset(
      path,
      width: width,
      height: height,
      placeholderBuilder: (context) => Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: Icon(fallbackIcon, size: iconSize),
      ),
    );
  }
}