// home_screen_helper.dart
import 'package:esim_ui8/views/home_screen/widgets/regional_listview_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../constants/dimens.dart';
import '../../models/country_model.dart';
import '../../models/destination_model.dart';
import '../../models/dummy_data.dart';

enum BackPressAction { popTab, showSnackBar, showLogoutDialog }

class HomeScreenState {
  final bool walletOnboarded;
  final bool showNavBar;
  final int selectedFilter;
  final int currentNavIndex;

  HomeScreenState({
    required this.walletOnboarded,
    required this.showNavBar,
    required this.selectedFilter,
    required this.currentNavIndex,
  });

  HomeScreenState copyWith({
    bool? walletOnboarded,
    bool? showNavBar,
    int? selectedFilter,
    int? currentNavIndex,
  }) {
    return HomeScreenState(
      walletOnboarded: walletOnboarded ?? this.walletOnboarded,
      showNavBar: showNavBar ?? this.showNavBar,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      currentNavIndex: currentNavIndex ?? this.currentNavIndex,
    );
  }
}

class HomeScreenHelper {
  final ValueNotifier<HomeScreenState> stateNotifier = ValueNotifier(
    HomeScreenState(
      walletOnboarded: false,
      showNavBar: true,
      selectedFilter: 0,
      currentNavIndex: 0,
    ),
  );

  final TextEditingController searchController = TextEditingController();
  DateTime? _lastBackPressTime;

  void init() {
    // Initialization logic if needed
  }

  void dispose() {
    searchController.dispose();
    stateNotifier.dispose();
  }

  void _updateState(HomeScreenState newState) {
    stateNotifier.value = newState;
  }

  void setWalletOnboarded(bool value) {
    _updateState(stateNotifier.value.copyWith(walletOnboarded: value));
  }

  void setShowNavBar(bool value) {
    _updateState(stateNotifier.value.copyWith(showNavBar: value));
  }

  void setSelectedFilter(int index) {
    _updateState(stateNotifier.value.copyWith(selectedFilter: index));
  }

  void setCurrentNavIndex(int index) {
    _updateState(stateNotifier.value.copyWith(currentNavIndex: index));
  }

  void onHomeTap() {
    _updateState(stateNotifier.value.copyWith(
      currentNavIndex: 0,
      showNavBar: true,
    ));
  }

  void completeWalletOnboarding() {
    _updateState(stateNotifier.value.copyWith(
      walletOnboarded: true,
      currentNavIndex: 2,
    ));
  }

  BackPressAction handleBackPressed() {
    final state = stateNotifier.value;

    if (state.currentNavIndex == 2) {
      setCurrentNavIndex(0);
      return BackPressAction.popTab;
    }

    final now = DateTime.now();
    final recent = _lastBackPressTime == null ||
        now.difference(_lastBackPressTime!) > const Duration(seconds: 2);

    if (recent) {
      _lastBackPressTime = now;
      return BackPressAction.showSnackBar;
    } else {
      return BackPressAction.showLogoutDialog;
    }
  }

  Widget buildContentForFilter({
    required BuildContext context,
    required Widget Function(List<Destination>) buildPopularDestinations,
    required Widget Function(List<Country>) buildCountryList,
    required Widget Function() buildGlobalContent,
  }) {
    final state = stateNotifier.value;

    switch (state.selectedFilter) {
      case 0:
        return Column(
          children: [
            buildPopularDestinations(DummyData.filterDataList[0].destinations),
            SizedBox(height: AppDimens.spaceXL.h),
            buildCountryList(DummyData.filterDataList[0].countries),
            SizedBox(height: AppDimens.spaceXL.h),
          ],
        );
      case 1:
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.marginHorizontal.w),
          child: const RegionList(),
        );
      case 2:
        return buildGlobalContent();
      default:
        return const SizedBox.shrink();
    }
  }
}