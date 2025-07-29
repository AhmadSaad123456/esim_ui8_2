import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../constants/dimens.dart';

class SocialIcon extends StatelessWidget {
  final String assetPath;
  final VoidCallback onPressed;
  final String semanticLabel;

  const SocialIcon({
    super.key,
    required this.assetPath,
    required this.onPressed,
    required this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: SvgPicture.asset(
        assetPath,
        width: AppDimens.socialIconSize,
        height: AppDimens.socialIconSize,
      ),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
    );
  }
}