// saved_cards_page.dart
import 'package:flutter/material.dart';
import '../../constants/app_strings.dart' show AppStrings;
import '../base_screen/base_screen.dart';
import 'widgets/saved_cards_body_content.dart';

class SaveCard extends StatefulWidget {
  const SaveCard({super.key});

  @override
  SaveCardState createState() => SaveCardState();
}

class SaveCardState extends State<SaveCard> {
  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: AppStrings.savedCardsTitle,
      child: const SavedCardsBodyContent(),
    );
  }
}