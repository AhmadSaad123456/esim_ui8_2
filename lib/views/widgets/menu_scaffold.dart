import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../country_list/widgets/custom_bottom_navbar.dart';
import '../home_screen/widgets/main_screen_menu.dart';

class MenuScaffold extends StatefulWidget {
  final Widget child;
  final Color backgroundColor;
  final bool showNavBar;
  final int? currentNavIndex;
  final Function(int)? onNavTap;
  final VoidCallback? onHomeTap;

  const MenuScaffold({
    Key? key,
    required this.child,
    this.backgroundColor = Colors.white,
    this.showNavBar = false,
    this.currentNavIndex,
    this.onNavTap,
    this.onHomeTap,
  }) : super(key: key);

  @override
  State<MenuScaffold> createState() => _MenuScaffoldState();
}

class _MenuScaffoldState extends State<MenuScaffold>
    with SingleTickerProviderStateMixin {
  bool _isMenuOpen = false;
  final double _menuWidth = 250.0;

  // Make toggleMenu public
  void toggleMenu() => setState(() => _isMenuOpen = !_isMenuOpen);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.backgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            // Menu panel
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              top: 0,
              bottom: 0,
              left: _isMenuOpen ? 0 : -_menuWidth,
              right: _isMenuOpen ? 0 : _menuWidth,
              child: MainScreenMenu(
                onProfileTap: toggleMenu,
                onHomeTap: widget.onHomeTap ?? toggleMenu,
              ),
            ),

            // Overlay to close menu
            if (_isMenuOpen)
              Positioned(
                left: _menuWidth,
                top: 0,
                right: 0,
                bottom: 0,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: toggleMenu,
                  child: Container(color: Colors.transparent),
                ),
              ),

            // Main content panel
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              left: 0,
              right: 0,
              top: _isMenuOpen ? 40.h : 0,
              bottom: 0,
              child: Padding(
                padding: _isMenuOpen ? EdgeInsets.only(top: 15.h) : EdgeInsets.zero,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  transform: Matrix4.identity()
                    ..translate(_isMenuOpen ? _menuWidth : 0.0)
                    ..scale(_isMenuOpen ? 0.93 : 1.0, _isMenuOpen ? 0.90 : 1.0),
                  transformAlignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: widget.backgroundColor,
                    borderRadius: BorderRadius.circular(_isMenuOpen ? 17.r : 0),
                    boxShadow: _isMenuOpen
                        ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.33),
                        blurRadius: 20.w,
                        offset: const Offset(-30, 0),
                      )
                    ]
                        : [],
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: IgnorePointer(
                    ignoring: _isMenuOpen,
                    child: Column(
                      children: [
                        // Provide toggleMenu to child widgets via callback
                        _MenuProvider(
                          toggleMenu: toggleMenu,
                          child: Expanded(child: widget.child),
                        ),
                        if (widget.showNavBar && widget.onNavTap != null)
                          SafeArea(
                            top: false,
                            bottom: true,
                            child: CustomBottomNavBar(
                              currentIndex: widget.currentNavIndex ?? 0,
                              onTap: widget.onNavTap!,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Helper widget to provide toggleMenu to children
class _MenuProvider extends InheritedWidget {
  final VoidCallback toggleMenu;

  const _MenuProvider({
    required this.toggleMenu,
    required Widget child,
  }) : super(child: child);

  static _MenuProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_MenuProvider>();
  }

  @override
  bool updateShouldNotify(covariant _MenuProvider oldWidget) {
    return toggleMenu != oldWidget.toggleMenu;
  }
}

// Helper extension to access toggleMenu easily
extension MenuContext on BuildContext {
  VoidCallback? get toggleMenu => _MenuProvider.of(this)?.toggleMenu;
}