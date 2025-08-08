// lib/views/widgets/nested_screen_scaffold.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NestedScreenScaffold extends StatelessWidget {
  /// The main content displayed below the toolbar.
  final Widget child;

  /// An optional widget in the toolbar after the back button.
  final Widget? trailing;

  /// Background color for the scaffold.
  final Color backgroundColor;

  /// Padding for the toolbar row.
  final EdgeInsets? toolbarPadding;

  /// Whether to apply a SafeArea top inset.
  final bool safeAreaTop;

  /// Whether to apply a SafeArea bottom inset.
  final bool safeAreaBottom;

  const NestedScreenScaffold({
    Key? key,
    required this.child,
    this.trailing,
    this.backgroundColor = Colors.white,
    this.toolbarPadding,
    this.safeAreaTop = true,
    this.safeAreaBottom = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        top: safeAreaTop,
        bottom: safeAreaBottom,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildToolbar(context),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }

  Widget _buildToolbar(BuildContext context) {
    return Padding(
      padding: toolbarPadding ?? EdgeInsets.only(left: 20.w, top: 26.h, right: 20.w),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              if (Navigator.of(context).canPop()) Navigator.of(context).pop();
            },
            child: Icon(
              Icons.arrow_back,
              size: 24.w,
              color: const Color(0xFF252525),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(child: trailing ?? const SizedBox.shrink()),
        ],
      ),
    );
  }
}