// languages_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../base_screen/base_screen.dart';

import '../../constants/app_strings.dart';
import '../../constants/app_colors.dart';
import '../../constants/dimens.dart';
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
        borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
        color: AppColors.countryCardBackground,
      ),
      padding: EdgeInsets.symmetric(horizontal: AppDimens.spaceS.w),
      margin: EdgeInsets.only(
        bottom: AppDimens.spacing22.h,
        left: AppDimens.spacing22.w,
        right: AppDimens.spacing22.w,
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
            fontSize: AppDimens.fontSizeSmall.sp,
          ),
          contentPadding: EdgeInsets.symmetric(vertical: AppDimens.spaceS.h),
          prefixIcon: Padding(
            padding: EdgeInsets.all(AppDimens.spaceS.h),
            child: SvgPicture.asset(
              AppAssets.searchIcon,
              width: AppDimens.fontSizeSmall.w,
              height: AppDimens.fontSizeSmall.h,
            ),
          ),
          prefixIconConstraints: BoxConstraints(
            minWidth: AppDimens.iconSizeMedium.w + AppDimens.spaceS.w * 2,
            minHeight: AppDimens.iconSizeMedium.h + AppDimens.spaceS.h * 2,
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
          vertical: AppDimens.spacing13.h,
          horizontal: AppDimens.spacing18.w,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              language["name"]!,
              style: TextStyle(
                fontFamily: AppFonts.afacad,
                color: isSelected ? AppColors.textGray : AppColors.greyColor,
                fontSize: AppDimens.fontSizeM.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (isSelected)
              SvgPicture.asset(
                AppAssets.checkIcon,
                width: AppDimens.iconSizeM.w,
                height: AppDimens.iconSizeM.h,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageList() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimens.radiusM.r),
        color: AppColors.countryCardBackground,
      ),
      // Fixed: Use spacing17 from AppDimens
      margin: EdgeInsets.symmetric(horizontal: 17.w), // Use raw value since it's defined
      child: ListView.separated(
        padding: EdgeInsets.only(bottom: AppDimens.spacing13.h),
        itemCount: filteredLanguages.length,
        separatorBuilder: (context, index) => Divider(
          height: 1.h,
          thickness: 1.h,
          color: AppColors.cardBorder,
          indent: AppDimens.spaceXS.w,
          endIndent: AppDimens.spaceXS.w,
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
        // Fixed: Use contactHeaderLeftPadding which is 20.0
        left: AppDimens.contactHeaderLeftPadding,
        top: AppDimens.headerTopPadding,
        bottom: AppDimens.spacingMediumSmall,
        // Fixed: Use contactHeaderRightPadding which is 20.0
        right: AppDimens.contactHeaderRightPadding,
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