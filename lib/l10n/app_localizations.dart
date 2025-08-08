import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
  _AppLocalizationsDelegate();

  // String getters
  String get signUp => 'Sign up';
  String get welcomeMessage => 'Welcome to My Flutter App!';
  String get infoPrefix => 'By signing up, you agree to our';
  String get infoAction => ' Terms and Conditions.';
  String get bioPrefix => 'Joined us before? ';
  String get bioAction => 'Login';
  String get passwordBio => 'Forget Password';
  String get signInBio => 'Forget Password';
  String get forgotPassword => 'Forget Password';
  String get passwordHint => 'Enter your password';
  String get homeTitle => 'Don’t worry! Enter your registered email\naddress , and well send you a link to reset\nyour password';
  String get errorOccurred => 'An error occurred. Please try again.';
  String get bio2Prefix => 'New to Logistics? ';
  String get bio2Action => 'Register';
  String get bio3Action => 'Reset Password';
  String get bio4Action => 'OTP Verification';
  String get airmoneyTitle => "Airmoney & Membership";
  String get promotionBanner => "Give \$3.00 to every friend who tries eSIM. Start inviting now!";
  String get providerName => "Airtel";
  String get countryName => "America";
  String get dataPlan => "3GB/60min";
  String get validity => "Valid for 24 Days";
  String get voucherPrompt => "Do you have an Airmoney or eSIM voucher code?";
  String get voucherDetails => "Redeem your voucher code to add Airmoney or an eSIM to your account effortlessly.";
  String get redeemVoucher => "Redeem Voucher";
  String get membershipStatus => "Membership Status";
  String get nextLevel => "Next Level";
  String get silverTraveler => "Silver Traveler";
  String get remainingPurchase => "Remaining Purchase";
  String get transactionHistory => "Transaction History";
  String get contactUsTitle => "Contact Us";
  String get contactQuestion => "Have a question?";
  String get contactSubtitle => "Get in touch with us for inquiries, collaborations, or\nsupport—we're here to help!";
  String get openLiveChat => "Open live chat";
  String get openWhatsapp => "Open whatsapp";
  String get countryListTitle => 'Country List';
  String get jhonHead => 'JHON Head';
  String get iccidNumber => 'ICCID Number';
  String get available => 'Available';
  String get moreDetails => 'More Details';
  String get myPackage => 'My package';
  String get sevenDays => '7 Day';
  String get active => 'Active';
  String get dataUsage => 'DATA USAGE';
  String get morePackage => 'More Package';
  String get thirteenCountries => '13 Countries';
  String get searchHint => 'Where are you traveling?';
  String get popularDestinations => 'Popular Destination';
  String get countrySectionTitle => 'Country';
  String get local => 'Local';
  String get regional => 'Regional';
  String get global => 'Global';
  String get demoBalance => '\$54.65';
  String get backAgainMessage => 'Press back again to exit';
  String get userLoggedOut => 'User logged out';
  String get unitedKingdom => 'United Kingdom';
  String get languagesTitle => 'Languages';
  String get searchLanguagesHint => 'Search languages...';
  String get walletTitle => 'Wallet';
  String get transactionHistory2 => 'Transaction History';
  String get packageHistory => 'Package History';
  String get seeHistory => 'See your all history';
  String get refillNow => 'Refill Now';
  String get walletAddress => 'oxsow...5dv2';
  String get walletBalance => '\$54.65';
  String get userName => 'Jack Lewis';
  String get expiryDate => '06/21';
  String get standardCharter => 'Standard Charter';
  String get transactionDate => '01 Feb 2025';
  String get transactionAmount => '\$34.33';
  String get packageData => '1GB  :  7 Days';
  String get packageCountry => 'Brazil';
  String get packagePrice => '\$43';
  String get continueText => ' Continue ';
  String get eSimWarningMessage => 'eSIMs can only be installed once. Removing them will\nprevent reinstallation.';
  String get installationGuide => 'eSIM Installation Guide';
  String get installationGuideSteps => 'Tap "Install eSIM" → "Continue" twice → Wait for connection →\n'
      'Tap "Done."\n'
      'Set a label for your eSIM.\n'
      'Select "Primary" as your default line → Tap "Continue."\n'
      'Choose "Primary" for iMessage & FaceTime → Tap "Continue."\n'
      'Select eSIM for mobile data → Tap "Continue."';
  String get step1Title => 'Step 1: Installation Process';
  String get step1Description => 'Follow the on-screen prompts to install your eSIM';
  String get step2Title => 'Step 2: Connect to Network';
  String get step2Description => 'Network: China Mobile 5G\n[Install eSIM]';
  String get setupInstructionsTitle => 'Setup Instructions:';
  String get setupInstructionsSteps => '1• Go to Cellular/Mobile Data, select your eSIM, turn on\n "This Line", and set it as your mobile data plan.\n'
      '2• Open Network Selection, turn off Automatic, and\nmanually choose the correct network if needed.\n'
      '3• Enable Data Roaming for proper connectivity.';
  String get instructionVideo => 'Instruction Video';
  String get installESimButton => 'Install eSIM';
  String get apnTitle => 'APN';
  String get apnValue => 'The APN is set automatically.';
  String get networkNameTitle => 'Network name';
  String get networkNameValue => 'China Mobile 5G';
  String get dataRoamingTitle => 'NO';
  String get dataRoamingValue => 'DATA ROAMING';
  String get homeTab => 'Home';
  String get myESimTab => 'My eSIM';
  String get walletTab => 'Wallet';
  String get packageTab => 'Package';
  String get tMobileProvider => 'T.Mobile';
  String get bahrainCountry => 'Bahrain';
  String get exampleIccid => '32424042305235052405';
  String get examplePrice => '\$53.3';
  String get emailHint => 'Email address';
  String get emailOrMobileHint => 'Enter Your Email ID / Mobile';
  String get submit => 'Submit';
  String get selectPlan => "Select plan";
  String get planTravelDaysHint => "How many days are you traveling";
  String get areYouSureLogout => "Are you sure you want\n to log out?";
  String get logout => "Log out";
  String get cancel => "Cancel";
  String get installESimTitle => 'Install esim';
  String get addressLabel => 'Address';
  String get activationCodeLabel => 'Activvation.code';
  String get networkInfoApn => 'APN';
  String get networkInfoName => 'Network name';
  String get networkInfoNo => 'NO';
  String get moreInfoTitle => "More Info";
  String get aboutESim => "About eSIM";
  String get privacyPolicy => "Privacy Policy";
  String get termsCondition => "Terms & Condition";
  String get currentESims => "Current eSIMs";
  String get archivedESims => "Archived eSIMs";
  String get topUp => "Top up";
  String get details => "Details";
  String get orderCompletedTitle => "Order Completed";
  String get thankYouMessage => "Thank you for your order.";
  String get confirmationMessage => "We've sent you a confirmation receipt to\naliakramch42@gmail.com.";
  String get orderIdText => "ORDER ID: 670345225-83252077";
  String get viewESimDetails => "View eSIM Details";
  String get viewESimDetailsPressed => 'View eSIM Details pressed';
  String get orders => "Orders";
  String get packageName => "Package name";
  String get data => "Data";
  String get day => "Day";
  String get states => "States";
  String get price => "Price";
  String get connectYourAccount => 'Connect Your account';
  String get organizationInviteDescription => 'Received an invite from your organisation? Enter your organization email to verify your account';
  String get exampleEmail => 'soulfuldesign@gmail.com';
  String get verifyAccount => 'Verify account';
  String get organizationFooterText => 'By connecting your account, joined organization can manage eSIM packages they assign to you';
  String get organizationTitle => 'Organization';
  String get enterOtpMessage => "Enter OTP number we've sent you";
  String get otpExampleEmail => 'speedster22@gmail.com';
  String get learnHowToInstallESim => 'Learn how to install your esim';
  String get whatDoYouNeedToDo => 'What do you need to do?';
  String get activateYourESim => 'Activate your esim';
  String get activateYourESimDesc => 'Only activate it at your destination. otherwise, data will start being used';
  String get installYourESim => 'Install your esim';
  String get installYourESimDesc => 'Get in touch with us for inquiries, collaborations, or support—we\'re here to help!';
  String get manualYourESim => 'Manual your esim';
  String get manualYourESimDesc => 'Save it on your phone in case you don\'t have Internet connection';
  String get downloadPdfGuide => 'Download the pdf guide';
  String get downloadPdfGuideDesc => 'Save it on your phone in case you don\'t have Internet connection';
  String get needHelpOrSupport => 'Need help or support?';
  String get weAreHereForYou => 'We are here for you\n    we have 24/7 support';
  String get letsTalk => 'Let\'s talk';
  String get qrCodeScanTitle => 'QR code scan';
  String get qrCodeScanDescription => 'Scan the QR code by printing or displaying the\ncode on another device to install your eSIM.';
  String get referAndEarn => "Refer & Earn";
  String get referralOffer => "Give USD \$3.00, Get USD \$3.00";
  String get learnMore => "Learn More";
  String get shareYourCode => "Share Your Referral Code";
  String get referralDescription => "Get \$3 credit for each friend who signs up and makes a purchase. They get \$3 off their first order!";
  String get termsAndConditions => "Terms & Conditions";
  String get yourReferralCode => "YOUR REFERRAL CODE";
  String get shareNow => "Share Now";
  String get orShareWith => "Or Share With";
  String get referralCopied => 'Referral code copied to clipboard';
  String get sampleReferralCode => "45345345GDF4543546RRREVV53453";
  String get learnMorePressed => 'Learn More pressed';
  String get termsPressed => 'Terms pressed';
  String get shareNowPressed => 'Share Now pressed';
  String get whatsappPressed => 'WhatsApp pressed';
  String get facebookPressed => 'Facebook pressed';
  String get messengerPressed => 'Messenger pressed';
  String get resetPasswordTitle => 'Reset Password';
  String get newPasswordHint => 'New Password';
  String get confirmPasswordHint => 'Confirm New Password';
  String get submitButton => 'Submit';
  String get savedCardsTitle => "Saved cards";
  String get noSavedCardsTitle => "You dont have any saved cards yet";
  String get noSavedCardsDescription => "When you add a new card, you'll see your saved card details here";
  String get addNewCardButton => "Add New Card";
  String get secureCheckout => "Secure Checkout";
  String get deviceCompatibilityNotice => "Before placing your order, please ensure your device is eSIM compatible and network-unlocked.";
  String get amountToBePaid => "Amount To Be Paid";
  String get completeOrder => "Complete Order";
  String get totalPrice324 => "\$324.00 USD";
  String get networkAirtel => "Airtel";
  String get planDetails => "3GB/60min";
  String get validity24Days => "Valid for 24 Days";
  String get countryAmerica => "America";
  String get price53 => "\$53.3";
  String get activate => 'Activate';
  String get plan3GB60min => "3GB/60min";
  String get price53_3 => "\$53.3";
  String get networkTMobile => "T.Mobile";
  String get countryBahrain => "Bahrain";
  String get countryUSA => "USA";
  String get countryRomania => "Romania";
  String get networkTelstra => "Telstra";
  String get networkVodafone => "Vodafone";
  String get networkOpts => "opts";
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return SynchronousFuture<AppLocalizations>(AppLocalizations(locale));
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}