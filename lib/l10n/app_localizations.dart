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
  /// **'Log In to your account'**
  String get login_your_account;

  /// No description provided for @account_text.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account_text;

  /// No description provided for @personal_information_text.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get personal_information_text;

  /// No description provided for @change_personal_information_text.
  ///
  /// In en, this message translates to:
  /// **'Edit personal information'**
  String get change_personal_information_text;

  /// No description provided for @favorite_text.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorite_text;

  /// No description provided for @favorite_products_text.
  ///
  /// In en, this message translates to:
  /// **'Your Favorite Products'**
  String get favorite_products_text;

  /// No description provided for @orders_text.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders_text;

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
  /// **'Notification Settings'**
  String get notification_settings_text;

  /// No description provided for @language_text.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language_text;

  /// No description provided for @change_language_text.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get change_language_text;

  /// No description provided for @mode_text.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get mode_text;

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

  /// No description provided for @arabic_text.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic_text;

  /// No description provided for @english_text.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english_text;

  /// No description provided for @light_mode_text.
  ///
  /// In en, this message translates to:
  /// **'Light'**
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
  /// **'Change the email'**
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

  /// No description provided for @choose_your_type_of_shopping.
  ///
  /// In en, this message translates to:
  /// **'Choose your type of shopping'**
  String get choose_your_type_of_shopping;

  /// No description provided for @do_you_want_to_buy_wholesale_or_retail.
  ///
  /// In en, this message translates to:
  /// **'Do you want to buy wholesale or retail?'**
  String get do_you_want_to_buy_wholesale_or_retail;

  /// No description provided for @wholesale_text.
  ///
  /// In en, this message translates to:
  /// **'Wholesale'**
  String get wholesale_text;

  /// No description provided for @retail_text.
  ///
  /// In en, this message translates to:
  /// **'Retail'**
  String get retail_text;

  /// No description provided for @continue_text.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continue_text;

  /// No description provided for @choose_user.
  ///
  /// In en, this message translates to:
  /// **'Choose the user'**
  String get choose_user;

  /// No description provided for @recently_arrived_text.
  ///
  /// In en, this message translates to:
  /// **'Recently Arrived'**
  String get recently_arrived_text;

  /// No description provided for @browse_categories_text.
  ///
  /// In en, this message translates to:
  /// **'Browse Categories'**
  String get browse_categories_text;

  /// No description provided for @search_text.
  ///
  /// In en, this message translates to:
  /// **'Search in {value}'**
  String search_text(Object value);

  /// No description provided for @discount_text.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount_text;

  /// No description provided for @pound_text.
  ///
  /// In en, this message translates to:
  /// **'Pound'**
  String get pound_text;

  /// No description provided for @sections_text.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get sections_text;

  /// No description provided for @most_popular_text.
  ///
  /// In en, this message translates to:
  /// **'Most popular'**
  String get most_popular_text;

  /// No description provided for @a_to_z_text.
  ///
  /// In en, this message translates to:
  /// **'A - Z'**
  String get a_to_z_text;

  /// No description provided for @z_to_a_text.
  ///
  /// In en, this message translates to:
  /// **'Z - A'**
  String get z_to_a_text;

  /// No description provided for @low_to_high_text.
  ///
  /// In en, this message translates to:
  /// **'Low to High'**
  String get low_to_high_text;

  /// No description provided for @high_to_low_text.
  ///
  /// In en, this message translates to:
  /// **'High to Low'**
  String get high_to_low_text;

  /// No description provided for @latest_text.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get latest_text;

  /// No description provided for @featured_discounts_text.
  ///
  /// In en, this message translates to:
  /// **'Featured discounts'**
  String get featured_discounts_text;

  /// No description provided for @filter_text.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter_text;

  /// No description provided for @sort_by_text.
  ///
  /// In en, this message translates to:
  /// **'Sort By'**
  String get sort_by_text;

  /// No description provided for @apply_text.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply_text;

  /// No description provided for @privacy_text.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy_text;

  /// No description provided for @logout_text.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout_text;

  /// No description provided for @shopping_cart_text.
  ///
  /// In en, this message translates to:
  /// **'Shopping cart'**
  String get shopping_cart_text;

  /// No description provided for @order_value_text.
  ///
  /// In en, this message translates to:
  /// **'Order Value'**
  String get order_value_text;

  /// No description provided for @products_plural_text.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products_plural_text;

  /// No description provided for @egp_text.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get egp_text;

  /// No description provided for @currency_text.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currency_text;

  /// No description provided for @delivery_charges_notice_text.
  ///
  /// In en, this message translates to:
  /// **'Delivery charges will be calculated at checkout'**
  String get delivery_charges_notice_text;

  /// No description provided for @continue_shopping_text.
  ///
  /// In en, this message translates to:
  /// **'Continue Shopping'**
  String get continue_shopping_text;

  /// No description provided for @checkout_text.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout_text;

  /// No description provided for @pay_with_text.
  ///
  /// In en, this message translates to:
  /// **'Pay with'**
  String get pay_with_text;

  /// No description provided for @cash_on_delivery_text.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get cash_on_delivery_text;

  /// No description provided for @pay_text.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay_text;

  /// No description provided for @choose_payment_method_first_text.
  ///
  /// In en, this message translates to:
  /// **'Choose a payment method first'**
  String get choose_payment_method_first_text;

  /// No description provided for @delivery_information_text.
  ///
  /// In en, this message translates to:
  /// **'Delivery information'**
  String get delivery_information_text;

  /// No description provided for @full_name_text.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get full_name_text;

  /// No description provided for @enter_full_name_text.
  ///
  /// In en, this message translates to:
  /// **'Enter full name'**
  String get enter_full_name_text;

  /// No description provided for @address_text.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address_text;

  /// No description provided for @enter_address_text.
  ///
  /// In en, this message translates to:
  /// **'Enter address'**
  String get enter_address_text;

  /// No description provided for @phone_text.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone_text;

  /// No description provided for @prices_text.
  ///
  /// In en, this message translates to:
  /// **'Prices'**
  String get prices_text;

  /// No description provided for @price_before_shipping_text.
  ///
  /// In en, this message translates to:
  /// **'Price before shipping'**
  String get price_before_shipping_text;

  /// No description provided for @shipping_fee_text.
  ///
  /// In en, this message translates to:
  /// **'Shipping fee'**
  String get shipping_fee_text;

  /// No description provided for @total_price_text.
  ///
  /// In en, this message translates to:
  /// **'Total price'**
  String get total_price_text;

  /// No description provided for @confirm_order_button_text.
  ///
  /// In en, this message translates to:
  /// **'Confirm order'**
  String get confirm_order_button_text;

  /// No description provided for @confirm_order_title_text.
  ///
  /// In en, this message translates to:
  /// **'Confirm order'**
  String get confirm_order_title_text;

  /// No description provided for @confirm_order_message_text.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to confirm the order?'**
  String get confirm_order_message_text;

  /// No description provided for @cancel_text.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel_text;

  /// No description provided for @confirm_text.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm_text;

  /// No description provided for @card_holder_name_text.
  ///
  /// In en, this message translates to:
  /// **'Card holder name'**
  String get card_holder_name_text;

  /// No description provided for @card_number_text.
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get card_number_text;

  /// No description provided for @expiry_date_text.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get expiry_date_text;

  /// No description provided for @payment_success_message_text.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get payment_success_message_text;

  /// No description provided for @pay_now_button_text.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get pay_now_button_text;

  /// No description provided for @logout_confirmation_text.
  ///
  /// In en, this message translates to:
  /// **'Logout confirmation'**
  String get logout_confirmation_text;

  /// No description provided for @logout_confirmation_message_shure_text.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logout_confirmation_message_shure_text;

  /// No description provided for @offers_discount_text.
  ///
  /// In en, this message translates to:
  /// **'Discounts & Offers'**
  String get offers_discount_text;

  /// No description provided for @all_products_text.
  ///
  /// In en, this message translates to:
  /// **'All Products'**
  String get all_products_text;

  /// No description provided for @chang_text.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get chang_text;

  /// No description provided for @change_name_text.
  ///
  /// In en, this message translates to:
  /// **'Change Name'**
  String get change_name_text;

  /// No description provided for @name_updated_successfully_text.
  ///
  /// In en, this message translates to:
  /// **'Name updated successfully'**
  String get name_updated_successfully_text;

  /// No description provided for @required_text.
  ///
  /// In en, this message translates to:
  /// **' required'**
  String get required_text;

  /// No description provided for @data_not_updated_text.
  ///
  /// In en, this message translates to:
  /// **'Data was not updated'**
  String get data_not_updated_text;

  /// No description provided for @required_field_text.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get required_field_text;

  /// No description provided for @no_products_in_section_text.
  ///
  /// In en, this message translates to:
  /// **'There are no products in this section at the moment'**
  String get no_products_in_section_text;

  /// No description provided for @browse_other_sections_text.
  ///
  /// In en, this message translates to:
  /// **'Browse other sections to find what you need'**
  String get browse_other_sections_text;

  /// No description provided for @empty_cart_text.
  ///
  /// In en, this message translates to:
  /// **'Your shopping cart is empty'**
  String get empty_cart_text;

  /// No description provided for @start_adding_products_text.
  ///
  /// In en, this message translates to:
  /// **'Start adding products to your cart'**
  String get start_adding_products_text;

  /// No description provided for @no_products_text.
  ///
  /// In en, this message translates to:
  /// **'No products available'**
  String get no_products_text;

  /// No description provided for @no_favorite_products_text.
  ///
  /// In en, this message translates to:
  /// **'No products in favorites'**
  String get no_favorite_products_text;

  /// No description provided for @products_favorites_empty_text.
  ///
  /// In en, this message translates to:
  /// **'The products you add to your favorites will appear here'**
  String get products_favorites_empty_text;

  /// No description provided for @error_occurred_text.
  ///
  /// In en, this message translates to:
  /// **'An error occurred'**
  String get error_occurred_text;

  /// No description provided for @product_load_failed_text.
  ///
  /// In en, this message translates to:
  /// **'Failed to load product'**
  String get product_load_failed_text;

  /// No description provided for @back_text.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back_text;

  /// No description provided for @brand_text.
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get brand_text;

  /// No description provided for @product_description_text.
  ///
  /// In en, this message translates to:
  /// **'Product Description'**
  String get product_description_text;

  /// No description provided for @product_properties_text.
  ///
  /// In en, this message translates to:
  /// **'Product Properties'**
  String get product_properties_text;

  /// No description provided for @no_data_text.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get no_data_text;

  /// No description provided for @quantity_text.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity_text;

  /// No description provided for @product_added_text.
  ///
  /// In en, this message translates to:
  /// **'Product added'**
  String get product_added_text;

  /// No description provided for @add_to_cart_text.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get add_to_cart_text;

  /// No description provided for @login_alert_title.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get login_alert_title;

  /// No description provided for @login_alert_message.
  ///
  /// In en, this message translates to:
  /// **'Please log in first to continue'**
  String get login_alert_message;

  /// No description provided for @product_removed_from_favorites_text.
  ///
  /// In en, this message translates to:
  /// **'Product removed from favorites'**
  String get product_removed_from_favorites_text;

  /// No description provided for @product_added_to_favorites_text.
  ///
  /// In en, this message translates to:
  /// **'Product added to favorites'**
  String get product_added_to_favorites_text;

  /// No description provided for @product_added_to_cart_text.
  ///
  /// In en, this message translates to:
  /// **'Product added to cart'**
  String get product_added_to_cart_text;

  /// No description provided for @product_removed_from_cart_text.
  ///
  /// In en, this message translates to:
  /// **'Product removed from cart'**
  String get product_removed_from_cart_text;

  /// No description provided for @delete_confirmation_title.
  ///
  /// In en, this message translates to:
  /// **'Delete Confirmation'**
  String get delete_confirmation_title;

  /// No description provided for @delete_text.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete_text;

  /// No description provided for @from_cart_text.
  ///
  /// In en, this message translates to:
  /// **'from cart'**
  String get from_cart_text;

  /// No description provided for @delete_confirmation_message_text.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete?'**
  String get delete_confirmation_message_text;

  /// No description provided for @removed_text.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get removed_text;

  /// No description provided for @enter_text_prompt.
  ///
  /// In en, this message translates to:
  /// **'Please enter'**
  String get enter_text_prompt;

  /// No description provided for @three_digits_only_text.
  ///
  /// In en, this message translates to:
  /// **'Must be 3 digits only'**
  String get three_digits_only_text;

  /// No description provided for @selected_text.
  ///
  /// In en, this message translates to:
  /// **'Selected:'**
  String get selected_text;

  /// No description provided for @phone_number_changed_success_text.
  ///
  /// In en, this message translates to:
  /// **'Phone number changed successfully'**
  String get phone_number_changed_success_text;

  /// No description provided for @password_changed_success_text.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully'**
  String get password_changed_success_text;

  /// No description provided for @current_password_incorrect_text.
  ///
  /// In en, this message translates to:
  /// **'Current password is incorrect'**
  String get current_password_incorrect_text;

  /// No description provided for @password_min_8_chars_text.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get password_min_8_chars_text;

  /// No description provided for @passwords_do_not_match_text.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwords_do_not_match_text;

  /// No description provided for @product_colors_text.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get product_colors_text;

  /// No description provided for @order_number_text.
  ///
  /// In en, this message translates to:
  /// **'Order Number'**
  String get order_number_text;

  /// No description provided for @order_date_text.
  ///
  /// In en, this message translates to:
  /// **'Order Date'**
  String get order_date_text;

  /// No description provided for @delivered_text.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered_text;

  /// No description provided for @pending_text.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending_text;

  /// No description provided for @shipped_text.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get shipped_text;

  /// No description provided for @canceled_text.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled_text;

  /// No description provided for @order_details_text.
  ///
  /// In en, this message translates to:
  /// **'Order Details'**
  String get order_details_text;

  /// No description provided for @order_info_text.
  ///
  /// In en, this message translates to:
  /// **'Order Info'**
  String get order_info_text;

  /// No description provided for @unit_price_text.
  ///
  /// In en, this message translates to:
  /// **'Unit Price'**
  String get unit_price_text;

  /// No description provided for @shipping_address_text.
  ///
  /// In en, this message translates to:
  /// **'Shipping Address'**
  String get shipping_address_text;

  /// No description provided for @recipient_name_text.
  ///
  /// In en, this message translates to:
  /// **'Recipient Name'**
  String get recipient_name_text;

  /// No description provided for @price_summary_text.
  ///
  /// In en, this message translates to:
  /// **'Price Summary'**
  String get price_summary_text;

  /// No description provided for @subtotal_text.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal_text;

  /// No description provided for @shipping_text.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get shipping_text;

  /// No description provided for @total_text.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total_text;

  /// No description provided for @close_text.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close_text;

  /// No description provided for @all_tab_text.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all_tab_text;

  /// No description provided for @offers_tab_text.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offers_tab_text;

  /// No description provided for @today_section_text.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today_section_text;

  /// No description provided for @earlier_section_text.
  ///
  /// In en, this message translates to:
  /// **'Earlier'**
  String get earlier_section_text;

  /// No description provided for @no_notifications_message_text.
  ///
  /// In en, this message translates to:
  /// **'No notifications right now'**
  String get no_notifications_message_text;

  /// No description provided for @all_caught_up_message_text.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get all_caught_up_message_text;

  /// No description provided for @press_again_to_exit_text.
  ///
  /// In en, this message translates to:
  /// **'Press again to exit the application'**
  String get press_again_to_exit_text;

  /// No description provided for @enter_cvv_text.
  ///
  /// In en, this message translates to:
  /// **'Please enter CVV'**
  String get enter_cvv_text;

  /// No description provided for @user_reviews_text.
  ///
  /// In en, this message translates to:
  /// **'User Reviews'**
  String get user_reviews_text;

  /// No description provided for @review_added_text.
  ///
  /// In en, this message translates to:
  /// **'Review added successfully'**
  String get review_added_text;

  /// No description provided for @no_reviews_yet_text.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get no_reviews_yet_text;

  /// No description provided for @add_your_review_text.
  ///
  /// In en, this message translates to:
  /// **'Add your review'**
  String get add_your_review_text;

  /// No description provided for @write_comment_hint_text.
  ///
  /// In en, this message translates to:
  /// **'Write your comment here...'**
  String get write_comment_hint_text;

  /// No description provided for @please_select_rating_text.
  ///
  /// In en, this message translates to:
  /// **'Please select a rating'**
  String get please_select_rating_text;

  /// No description provided for @sending_text.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending_text;

  /// No description provided for @submit_review_text.
  ///
  /// In en, this message translates to:
  /// **'Submit Review'**
  String get submit_review_text;

  /// No description provided for @addresses_text.
  ///
  /// In en, this message translates to:
  /// **'Addresses'**
  String get addresses_text;

  /// No description provided for @edit_address_text.
  ///
  /// In en, this message translates to:
  /// **'Edit Address'**
  String get edit_address_text;

  /// No description provided for @your_addresses_text.
  ///
  /// In en, this message translates to:
  /// **'Your Addresses'**
  String get your_addresses_text;

  /// No description provided for @no_addresses_yet_text.
  ///
  /// In en, this message translates to:
  /// **'No addresses yet'**
  String get no_addresses_yet_text;

  /// No description provided for @login_failed_text.
  ///
  /// In en, this message translates to:
  /// **'Login Failed'**
  String get login_failed_text;

  /// No description provided for @success_text.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success_text;

  /// No description provided for @error_text.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error_text;

  /// No description provided for @error_while_loading_text.
  ///
  /// In en, this message translates to:
  /// **'An error occurred while loading data'**
  String get error_while_loading_text;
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
