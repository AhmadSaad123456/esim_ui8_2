import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/dimens.dart';
import '../../router/app_router.dart';
import 'widgets/data_plan_item_widget.dart';
import 'widgets/section_header.dart';
import 'widgets/transaction_card.dart';
import 'widgets/wallet_card.dart';

const List<Map<String, String>> packageDataList = [
  {
    'name': 'Vadaphone',
    'data': '1GB',
    'validity': '7 Days',
    'country': 'Brazail',
    'price': '\$43',
    'image': 'assets/images/Vodaphone.png',
  },
  {
    'name': 'Telstra',
    'data': '1GB',
    'validity': '7 Days',
    'country': 'Brazail',
    'price': '\$43',
    'image': 'assets/images/Telstra.png',
  },
  {
    'name': 'optus',
    'data': '1GB',
    'validity': '7 Days',
    'country': 'Brazail',
    'price': '\$43',
    'image': 'assets/images/optus.png',
  },
  {
    'name': 'Orange',
    'data': '20 GB',
    'validity': '30 Days',
    'country': 'France',
    'price': '\$20',
    'image': 'assets/images/Vodaphone.png',
  },
];

class WalletMainPage extends StatelessWidget {
  final VoidCallback? onWalletMembershipOpened;
  final VoidCallback? onWalletMembershipClosed;

  const WalletMainPage({
    super.key,
    this.onWalletMembershipOpened,
    this.onWalletMembershipClosed,
  });

  @override
  Widget build(BuildContext context) {
    return WalletPage(
      onWalletMembershipOpened: onWalletMembershipOpened,
      onWalletMembershipClosed: onWalletMembershipClosed,
    );
  }
}

class WalletPage extends StatelessWidget {
  final VoidCallback? onWalletMembershipOpened;
  final VoidCallback? onWalletMembershipClosed;

  const WalletPage({
    super.key,
    this.onWalletMembershipOpened,
    this.onWalletMembershipClosed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  children: [
                    _buildAppHeader(),
                    _buildWalletCard(context),
                    const TransactionHistorySection(),
                    const PackageHistorySection(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildAppHeader() => Padding(
    padding: EdgeInsets.all(AppDimens.paddingLarge.r),
    child: AutoSizeText(
      AppStrings.walletTitle,
      maxLines: 1,
      style: TextStyle(
        fontSize: AppDimens.fontSizeLarge.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.36,
      ),
    ),
  );

  Widget _buildWalletCard(BuildContext context) => Padding(
    padding: EdgeInsets.all(0.r),
    child: WalletCard(
      onRefillPressed: () {
        onWalletMembershipOpened?.call();
        context.push(AppRouter.walletMembership).then((_) {
          onWalletMembershipClosed?.call();
        });
      },
    ),
  );
}

class TransactionHistorySection extends StatelessWidget {
  const TransactionHistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppDimens.paddingMedium),
          child: const SectionHeader(
            title: AppStrings.transactionHistory,
            showArrow: true,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimens.paddingMedium.w),
          child: Column(
            children: const [
              TransactionCard(
                bgColor: AppColors.successLight,
                iconType: 'download',
              ),
              SizedBox(height: AppDimens.spacingMedium),
              TransactionCard(
                bgColor: AppColors.errorLight,
                iconType: 'upload',
              ),
            ],
          ),
        ),
        SizedBox(height: AppDimens.spacingLarge.h),
      ],
    );
  }
}

class PackageHistorySection extends StatelessWidget {
  const PackageHistorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: AppDimens.paddingLarge.h,
              bottom: AppDimens.spacingMedium.h,
              left: AppDimens.paddingLarge.w,
            ),
            child: const SectionHeader(title: AppStrings.packageHistory),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 0.w),
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: packageDataList.length,
              separatorBuilder: (context, index) => Column(
                children: [
                  SizedBox(height: 6.h),
                  Container(
                    height: 1.h,
                    color: AppColors.divider,
                  ),
                  SizedBox(height: 5.h),
                ],
              ),
              itemBuilder: (context, index) {
                final package = packageDataList[index];
                return Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppDimens.paddingLarge.w,
                  ),
                  child: DataPlanCard(
                    providerName: package['name'] ?? '',
                    dataAmount: package['data'] ?? '',
                    validity: package['validity'] ?? '',
                    country: package['country'] ?? '',
                    price: package['price'] ?? '',
                    imagePath: package['image'] ?? '',
                  ),
                );
              },
            ),
          ),
          SizedBox(height: AppDimens.spacingLarge.h),
        ],
      ),
    );
  }
}
