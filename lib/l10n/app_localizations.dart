import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @onboarding_title_1.
  ///
  /// In en, this message translates to:
  /// **'Everything about your phone in one place'**
  String get onboarding_title_1;

  /// No description provided for @onboarding_desc_1.
  ///
  /// In en, this message translates to:
  /// **'From phones to accessories, all the products you need are available easily and with the best quality.'**
  String get onboarding_desc_1;

  /// No description provided for @onboarding_title_2.
  ///
  /// In en, this message translates to:
  /// **'Lots of choices from all your favorite brands'**
  String get onboarding_title_2;

  /// No description provided for @onboarding_desc_2.
  ///
  /// In en, this message translates to:
  /// **'Discover the latest models and offers from the most famous global and local brands.'**
  String get onboarding_desc_2;

  /// No description provided for @onboarding_title_3.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get onboarding_title_3;

  /// No description provided for @onboarding_desc_3.
  ///
  /// In en, this message translates to:
  /// **'Log in or create a new account to start shopping easily.'**
  String get onboarding_desc_3;

  /// No description provided for @next_button.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next_button;

  /// No description provided for @send_button.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send_button;

  /// No description provided for @get_started_button.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started_button;

  /// No description provided for @login_button.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get login_button;

  /// No description provided for @sign_up_button.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sign_up_button;

  /// No description provided for @auth_register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get auth_register;

  /// No description provided for @auth_login.
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get auth_login;

  /// No description provided for @welcome_back_text.
  ///
  /// In en, this message translates to:
  /// **'Welcome back!'**
  String get welcome_back_text;

  /// No description provided for @welcome_start_text.
  ///
  /// In en, this message translates to:
  /// **'Start shopping now'**
  String get welcome_start_text;

  /// No description provided for @email_text.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email_text;

  /// No description provided for @password_text.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password_text;

  /// No description provided for @confirm_password_text.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirm_password_text;

  /// No description provided for @forgot_password_text.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgot_password_text;

  /// No description provided for @skip_text.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip_text;

  /// No description provided for @or_sign_in_with_text.
  ///
  /// In en, this message translates to:
  /// **'Or sign in with'**
  String get or_sign_in_with_text;

  /// No description provided for @first_name_text.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get first_name_text;

  /// No description provided for @last_name_text.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get last_name_text;

  /// No description provided for @phone_number_text.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone_number_text;

  /// No description provided for @email_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email.'**
  String get email_validation_error;

  /// No description provided for @password_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters.'**
  String get password_validation_error;

  /// No description provided for @confirm_password_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get confirm_password_validation_error;

  /// No description provided for @first_name_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter your first name.'**
  String get first_name_validation_error;

  /// No description provided for @last_name_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name.'**
  String get last_name_validation_error;

  /// No description provided for @phone_number_validation_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number.'**
  String get phone_number_validation_error;

  /// No description provided for @select_country_text.
  ///
  /// In en, this message translates to:
  /// **'Select Country'**
  String get select_country_text;

  /// No description provided for @search_country_text.
  ///
  /// In en, this message translates to:
  /// **'Search for a country'**
  String get search_country_text;

  /// No description provided for @reset_password_text.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get reset_password_text;

  /// No description provided for @login_your_account.
  ///
  /// In en, this message translates to:
  /// **'Log in to your account'**
  String get login_your_account;

  /// No description provided for @account_text.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account_text;

  /// No description provided for @personal_info_text.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get personal_info_text;

  /// No description provided for @change_personal_info_text.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get change_personal_info_text;

  /// No description provided for @fevorite_text.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get fevorite_text;

  /// No description provided for @order_fevorite_text.
  ///
  /// In en, this message translates to:
  /// **'Your Favorite Products'**
  String get order_fevorite_text;

  /// No description provided for @order_text.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get order_text;

  /// No description provided for @order_history_text.
  ///
  /// In en, this message translates to:
  /// **'Order History'**
  String get order_history_text;

  /// No description provided for @settings_text.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings_text;

  /// No description provided for @notifications_text.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications_text;

  /// No description provided for @notification_settings_text.
  ///
  /// In en, this message translates to:
  /// **'Manage Notification Settings'**
  String get notification_settings_text;

  /// No description provided for @english_text.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english_text;

  /// No description provided for @cahnge_language_text.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get cahnge_language_text;

  /// No description provided for @mode_text.
  ///
  /// In en, this message translates to:
<<<<<<< HEAD
  /// **'Appearance'**
  String get dark_mode_text;
=======
  /// **'Dark Mode'**
  String get mode_text;
>>>>>>> 3ee2648a08a06e308be4e0a8c51a50be9aad6584

  /// No description provided for @enable_dark_mode_text.
  ///
  /// In en, this message translates to:
  /// **'Enable Dark Mode'**
  String get enable_dark_mode_text;

  /// No description provided for @call_us_text.
  ///
  /// In en, this message translates to:
  /// **'Call Us'**
  String get call_us_text;

  /// No description provided for @contact_us_text.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contact_us_text;

<<<<<<< HEAD
  /// No description provided for @otp_verification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otp_verification;

  /// No description provided for @enter_otp.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to your phone'**
  String get enter_otp;

  /// No description provided for @verify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verify;

  /// No description provided for @resend_code.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resend_code;

  /// No description provided for @otp_sent_to.
  ///
  /// In en, this message translates to:
  /// **'Code sent to'**
  String get otp_sent_to;

  /// No description provided for @code_sent_successfully.
  ///
  /// In en, this message translates to:
  /// **'Code sent successfully'**
  String get code_sent_successfully;

  /// No description provided for @resend_after.
  ///
  /// In en, this message translates to:
  /// **'Resend after'**
  String get resend_after;
=======
  /// No description provided for @edit_profile_text.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get edit_profile_text;

  /// No description provided for @change_account_mill_text.
  ///
  /// In en, this message translates to:
  /// **'Change Email'**
  String get change_account_mill_text;

  /// No description provided for @mail_account_text.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get mail_account_text;

  /// No description provided for @chang_mail_account_one_text.
  ///
  /// In en, this message translates to:
  /// **'Change the email in personal information'**
  String get chang_mail_account_one_text;

  /// No description provided for @change_phone_number_text.
  ///
  /// In en, this message translates to:
  /// **'Change Phone'**
  String get change_phone_number_text;

  /// No description provided for @edit_phone_text.
  ///
  /// In en, this message translates to:
  /// **'Edit Phone'**
  String get edit_phone_text;

  /// No description provided for @change_phone_persnol_text.
  ///
  /// In en, this message translates to:
  /// **'Change your personal phone'**
  String get change_phone_persnol_text;

  /// No description provided for @change_password_text.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get change_password_text;

  /// No description provided for @edit_password_text.
  ///
  /// In en, this message translates to:
  /// **'Edit Password'**
  String get edit_password_text;

  /// No description provided for @change_your_password_text.
  ///
  /// In en, this message translates to:
  /// **'Change your password'**
  String get change_your_password_text;

  /// No description provided for @password_old_text.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get password_old_text;

  /// No description provided for @password_new_text.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get password_new_text;

  /// No description provided for @password_confirm_text.
  ///
  /// In en, this message translates to:
  /// **'Confirm New Password'**
  String get password_confirm_text;

  /// No description provided for @save_text.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save_text;

  /// No description provided for @cheack_language_text.
  ///
  /// In en, this message translates to:
  /// **' choose language '**
  String get cheack_language_text;

  /// No description provided for @arabic_text.
  ///
  /// In en, this message translates to:
  /// **'arabic'**
  String get arabic_text;

  /// No description provided for @select_dark_mode_text.
  ///
  /// In en, this message translates to:
  /// **'Select Mode'**
  String get select_dark_mode_text;

  /// No description provided for @light_mode_text.
  ///
  /// In en, this message translates to:
  /// **' Light'**
  String get light_mode_text;

  /// No description provided for @dark_mode_text.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark_mode_text;

  /// No description provided for @system_mode_text.
  ///
  /// In en, this message translates to:
  /// **'System Mode'**
  String get system_mode_text;
>>>>>>> 3ee2648a08a06e308be4e0a8c51a50be9aad6584
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
