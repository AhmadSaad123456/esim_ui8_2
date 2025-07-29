// wallet_page_1.dart
import 'package:esim_ui8/views/wallet/saved/saved_card.dart';
import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import '../../utils/image_utils.dart';

class WalletPage extends StatefulWidget {
  final VoidCallback? onComplete;
  final VoidCallback onNext;

  const WalletPage({super.key, this.onComplete, required this.onNext});

  @override
  State<WalletPage> createState() => _WalletPageState();
}

class _WalletPageState extends State<WalletPage> {
  int _currentPage = 0;
  final List<Map<String, String>> _introPages = [
    {
      'title': 'Welcome to our loyalty program',
      'description': 'Earn more Airmoney with every level—unlock new cashback rewards as you go',
      'backgroundImage': 'assets/images/Layer_2.png',
      'foregroundImage': 'assets/images/Layer_1.png',
    },
    {
      'title': 'Level up your rewards',
      'description': 'Find out your membership level and start collecting rewards today',
      'backgroundImage': 'assets/images/Layer_2.png',
      'foregroundImage': 'assets/images/Layer_4.png',
    },
  ];

  void _goToNext() {
    setState(() {
      if (_currentPage < _introPages.length - 1) {
        _currentPage++;
      } else {
        if (widget.onComplete != null) widget.onComplete!();
        widget.onNext();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (_currentPage < _introPages.length) const AppHeader(),
            Expanded(
              child: (_currentPage < _introPages.length)
                  ? Center(
                child: _buildIntroPage(
                  _introPages[_currentPage],
                  _currentPage == _introPages.length - 1,
                ),
              )
                  : const SizedBox.shrink(),
            ),
            if (_currentPage < _introPages.length) _buildDots(),
            const SizedBox(height: 20),
            if (_currentPage < _introPages.length)
              NextButton(onPressed: _goToNext),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        _introPages.length,
            (i) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == i ? const Color(0xFF464646) : const Color(0xFFCCCCCC),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  Widget _buildIntroPage(Map<String, String> page, bool isLast) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        WelcomeTitle(title: page['title']!),
        SizedBox(height: MediaQuery.of(context).size.height * 0.04),
        PageImages(
          backgroundImage: page['backgroundImage']!,
          foregroundImage: page['foregroundImage']!,
          isSecondPage: isLast,
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.04),
        ProgramDescription(description: page['description']!),
      ],
    );
  }
}

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 28),
    margin: const EdgeInsets.only(bottom: 18),
    child: Row(),
  );
}

class WelcomeTitle extends StatelessWidget {
  final String title;
  const WelcomeTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: AutoSizeText(
      title,
      textAlign: TextAlign.center,
      maxLines: 2,
      minFontSize: 16,
      style: const TextStyle(
        color: Color(0xFF252525),
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

class PageImages extends StatelessWidget {
  final String backgroundImage;
  final String foregroundImage;
  final bool isSecondPage;

  const PageImages({super.key, required this.backgroundImage, required this.foregroundImage, required this.isSecondPage});

  @override
  Widget build(BuildContext context) => Center(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: 290,
        height: 311,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Positioned(
              bottom: 0,
              child: ImageUtils.safeImage( // Updated
                backgroundImage,
                290,
                208,
              ),
            ),
            Positioned(
              bottom: 0,
              child: ImageUtils.safeImage( // Updated
                foregroundImage,
                240,
                isSecondPage ? 311 : 248,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class ProgramDescription extends StatelessWidget {
  final String description;
  const ProgramDescription({super.key, required this.description});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 22),
    child: AutoSizeText(
      description,
      textAlign: TextAlign.center,
      maxLines: 2,
      minFontSize: 14,
      style: const TextStyle(
        color: Color(0xFF252525),
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

class NextButton extends StatelessWidget {
  final VoidCallback onPressed;
  const NextButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 21),
    child: InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF464646), width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const AutoSizeText(
          "Next",
          maxLines: 1,
          minFontSize: 16,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF464646),
          ),
        ),
      ),
    ),
  );
}