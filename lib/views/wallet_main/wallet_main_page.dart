import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../constants/dimens.dart';
import 'widgets/data_plan_item_widget.dart';
import 'widgets/section_header.dart';
import 'widgets/transaction_card.dart';
import 'widgets/wallet_card.dart';
import 'package:esim_ui8/views/wallet_membership/wallet_membership_page.dart';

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
    this.onWalletMembershipClosed
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.walletTitle,
      theme: ThemeData(
        fontFamily: 'Afacad',
        scaffoldBackgroundColor: AppColors.scaffoldBackground,
      ),
      home: WalletPage(
        onWalletMembershipOpened: onWalletMembershipOpened,
        onWalletMembershipClosed: onWalletMembershipClosed,
      ),
    );
  }
}

class WalletPage extends StatelessWidget {
  final VoidCallback? onWalletMembershipOpened;
  final VoidCallback? onWalletMembershipClosed;

  const WalletPage({
    super.key,
    this.onWalletMembershipOpened,
    this.onWalletMembershipClosed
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
    padding: AppDimens.appHeaderPadding,
    child: AutoSizeText(
      AppStrings.walletTitle,
      maxLines: 1,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.36,
      ),
    ),
  );

  Widget _buildWalletCard(BuildContext context) => Padding(
    padding: AppDimens.walletCardPadding,
    child: WalletCard(
      onRefillPressed: () {
        onWalletMembershipOpened?.call();
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const WalletMembershipPage(),
          ),
        ).then((_) {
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
        const Padding(
          padding: AppDimens.sectionPadding,
          child: SectionHeader(
            title: AppStrings.transactionHistory,
            showArrow: true,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
          child: Column(
            children: const [
              TransactionCard(
                bgColor: AppColors.successBg,
                iconType: 'download',
              ),
              AppDimens.mediumSpacer,
              TransactionCard(
                bgColor: AppColors.errorBg,
                iconType: 'upload',
              ),
            ],
          ),
        ),
        AppDimens.largeSpacer,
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
      decoration: const BoxDecoration(
        color: AppColors.sectionBg,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 20, bottom: 16, left: 20),
            child: SectionHeader(title: AppStrings.packageHistory),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: packageDataList.length,
              separatorBuilder: (context, index) => Column(
                children: [
                  const SizedBox(height: 6),
                  Container(
                    height: 1,
                    color: const Color(0xFFE0E0E0),
                  ),
                  const SizedBox(height: 5),
                ],
              ),
              itemBuilder: (context, index) {
                final package = packageDataList[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: DataPlanCard(
                    providerName: package['name']!,
                    dataAmount: package['data']!,
                    validity: package['validity']!,
                    country: package['country']!,
                    price: package['price']!,
                    imagePath: package['image']!,
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}