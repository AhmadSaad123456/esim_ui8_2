// languages_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../base_screen/base_screen.dart';

import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_sizes.dart';
import '../../constants/app_assets.dart';
import '../../constants/app_fonts.dart';

class Languages extends StatefulWidget {
  const Languages({super.key});
  @override
  LanguagesState createState() => LanguagesState();
}

class LanguagesState extends State<Languages> {
  final TextEditingController _searchController = TextEditingController();
  String? selectedLanguage;
  List<Map<String, String>> filteredLanguages = [];

  @override
  void initState() {
    super.initState();
    selectedLanguage = AppStrings.languageList.first["name"];
    filteredLanguages = List.from(AppStrings.languageList);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterLanguages(String query) {
    setState(() {
      filteredLanguages = query.isEmpty
          ? List.from(AppStrings.languageList)
          : AppStrings.languageList
          .where((lang) => lang["name"]!
          .toLowerCase()
          .contains(query.toLowerCase()))
          .toList();
    });
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.countryCardBackground,
      ),
      padding: EdgeInsets.symmetric(horizontal: AppSizes.spacingSmall.w),
      margin: EdgeInsets.only(
        bottom: AppSizes.spacing22.h,
        left: AppSizes.spacing22.w,
        right: AppSizes.spacing22.w,
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _filterLanguages,
        textAlign: TextAlign.start,
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: AppStrings.searchLanguagesHint,
          hintStyle: TextStyle(
            fontFamily: AppFonts.afacad,
            color: AppColors.textGray,
            fontSize: AppSizes.fontSizeSmall.sp,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: AppSizes.spacingSmall.h),
          prefixIcon: Padding(
            padding: EdgeInsets.all(AppSizes.spacingSmall.h),
            child: SvgPicture.asset(
              AppAssets.searchIcon,
              width: AppSizes.iconSizeMedium.w,
              height: AppSizes.iconSizeMedium.h,
            ),
          ),
          isDense: true,
        ),
      ),
    );
  }

  Widget _buildLanguageItem(Map<String, String> language) {
    final isSelected = language["name"] == selectedLanguage;
    return InkWell(
      onTap: () => setState(() => selectedLanguage = language["name"]),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: AppSizes.spacing13.h,
          horizontal: AppSizes.spacing18.w,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              language["name"]!,
              style: TextStyle(
                fontFamily: AppFonts.afacad,
                color: isSelected ? AppColors.textGray : AppColors.greyColor,
                fontSize: AppSizes.fontSizeMedium.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (isSelected)
              SvgPicture.asset(
                AppAssets.checkIcon,
                width: AppSizes.iconSizeMedium.w,
                height: AppSizes.iconSizeMedium.h,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageList() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppSizes.cardBorderRadius.r),
        color: AppColors.countryCardBackground,
      ),
      margin: EdgeInsets.symmetric(horizontal: AppSizes.spacing17.w),
      child: ListView.separated(
        padding: EdgeInsets.only(bottom: AppSizes.spacing13.h),
        itemCount: filteredLanguages.length,
        separatorBuilder: (context, index) => Divider(
          height: 1.h,
          thickness: 1.h,
          color: AppColors.cardBorder,
          indent: AppSizes.spacingExtraSmall.w,
          endIndent: AppSizes.spacingExtraSmall.w,
        ),
        itemBuilder: (context, index) =>
            _buildLanguageItem(filteredLanguages[index]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseScreen(
      title: AppStrings.languagesTitle,
      backgroundColor: AppColors.backgroundLight,
      toolbarPadding: EdgeInsets.only(
        left: AppSizes.paddingHeaderHorizontal,
        top: AppSizes.headerTopPadding,
        bottom: AppSizes.spacingMediumSmall,
        right: AppSizes.paddingHeaderHorizontal,
      ),
      child: Column(
        children: [
          _buildSearchBar(),
          Expanded(child: _buildLanguageList()),
        ],
      ),
    );
  }
}