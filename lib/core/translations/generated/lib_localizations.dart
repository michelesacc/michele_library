import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'lib_localizations_en.dart';
import 'lib_localizations_es.dart';
import 'lib_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of MicheleLibLocalizations
/// returned by `MicheleLibLocalizations.of(context)`.
///
/// Applications need to include `MicheleLibLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/lib_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: MicheleLibLocalizations.localizationsDelegates,
///   supportedLocales: MicheleLibLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the MicheleLibLocalizations.supportedLocales
/// property.
abstract class MicheleLibLocalizations {
  MicheleLibLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static MicheleLibLocalizations? of(BuildContext context) {
    return Localizations.of<MicheleLibLocalizations>(context, MicheleLibLocalizations);
  }

  static const LocalizationsDelegate<MicheleLibLocalizations> delegate = _MicheleLibLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('es'), Locale('it')];

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'Michele Library'**
  String get app_name;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @force_login.
  ///
  /// In en, this message translates to:
  /// **'You must log in to use the app'**
  String get force_login;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @account_login.
  ///
  /// In en, this message translates to:
  /// **'Log in to your account'**
  String get account_login;

  /// No description provided for @enter_company_credentials.
  ///
  /// In en, this message translates to:
  /// **'Enter your company credentials to continue'**
  String get enter_company_credentials;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @read_privacy.
  ///
  /// In en, this message translates to:
  /// **'Read the privacy statement'**
  String get read_privacy;

  /// No description provided for @terms_and_conditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get terms_and_conditions;

  /// No description provided for @read_terms_and_conditions.
  ///
  /// In en, this message translates to:
  /// **'Read the general terms and conditions of use'**
  String get read_terms_and_conditions;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @force_access.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized user.\n\nA request has been sent to the support team.\n\nPlease wait...'**
  String get force_access;

  /// No description provided for @user_list.
  ///
  /// In en, this message translates to:
  /// **'List of users'**
  String get user_list;

  /// No description provided for @enable_user.
  ///
  /// In en, this message translates to:
  /// **'Enable user'**
  String get enable_user;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @car_list.
  ///
  /// In en, this message translates to:
  /// **'List of cars'**
  String get car_list;

  /// No description provided for @no_user_car.
  ///
  /// In en, this message translates to:
  /// **'No car found.\n\nAsk technical support to add your car.'**
  String get no_user_car;

  /// No description provided for @no_car.
  ///
  /// In en, this message translates to:
  /// **'No cars found.\n\nUse the \'+\' button to add one.'**
  String get no_car;

  /// No description provided for @company_up.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company_up;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'company'**
  String get company;

  /// No description provided for @add_company.
  ///
  /// In en, this message translates to:
  /// **'Add company'**
  String get add_company;

  /// No description provided for @enter_company_hint.
  ///
  /// In en, this message translates to:
  /// **'Enter the company name'**
  String get enter_company_hint;

  /// No description provided for @add_a_new.
  ///
  /// In en, this message translates to:
  /// **'Add a new {value}'**
  String add_a_new(String value);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @email_address.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get email_address;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @empty_password_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get empty_password_error;

  /// No description provided for @empty_email_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter an email address'**
  String get empty_email_error;

  /// No description provided for @invalid_email_error.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get invalid_email_error;

  /// No description provided for @password_email_error.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email and/or password. Please double-check the information you entered and try again.'**
  String get password_email_error;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @leave_app_description.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to leave the app?'**
  String get leave_app_description;

  /// No description provided for @never_mind.
  ///
  /// In en, this message translates to:
  /// **'Never mind'**
  String get never_mind;

  /// No description provided for @leave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @information.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get information;

  /// No description provided for @mock_location.
  ///
  /// In en, this message translates to:
  /// **'A simulated geolocation has been detected. It is not possible to proceed with saving.'**
  String get mock_location;

  /// No description provided for @location_denied.
  ///
  /// In en, this message translates to:
  /// **'We cannot access your location if you deny permission.'**
  String get location_denied;

  /// No description provided for @location_permanently_denied.
  ///
  /// In en, this message translates to:
  /// **'Location permissions are required to access your location. Open the app settings to enable them.'**
  String get location_permanently_denied;

  /// No description provided for @operation_error.
  ///
  /// In en, this message translates to:
  /// **'There was an error while saving. Please try again.'**
  String get operation_error;

  /// No description provided for @clock_in_out.
  ///
  /// In en, this message translates to:
  /// **'Clock In/Out'**
  String get clock_in_out;

  /// No description provided for @clock_in_out_manage.
  ///
  /// In en, this message translates to:
  /// **'You can now manage your clocking in/out directly using the button below'**
  String get clock_in_out_manage;

  /// No description provided for @clock_in_out_presence.
  ///
  /// In en, this message translates to:
  /// **'Attendance clocking'**
  String get clock_in_out_presence;

  /// No description provided for @clock_in_out_record.
  ///
  /// In en, this message translates to:
  /// **'Record your workday start and end times, with location tracking.'**
  String get clock_in_out_record;

  /// No description provided for @clock_in_your_record_ready.
  ///
  /// In en, this message translates to:
  /// **'Ready to start your shift'**
  String get clock_in_your_record_ready;

  /// No description provided for @clock_in_your_record_ready_description.
  ///
  /// In en, this message translates to:
  /// **'Record your clock-in time when you start and your clock-out time when you finish work.'**
  String get clock_in_your_record_ready_description;

  /// No description provided for @clock_in_out_timing.
  ///
  /// In en, this message translates to:
  /// **'You have already worked today: {value} hours.'**
  String clock_in_out_timing(String value);

  /// No description provided for @clock_in_recorded_timing.
  ///
  /// In en, this message translates to:
  /// **'Entry recorded at: {value}'**
  String clock_in_recorded_timing(String value);

  /// No description provided for @clock_in_your_record.
  ///
  /// In en, this message translates to:
  /// **'Log your clock-in.'**
  String get clock_in_your_record;

  /// No description provided for @clock_out_your_record_ready.
  ///
  /// In en, this message translates to:
  /// **'Work shift in progress'**
  String get clock_out_your_record_ready;

  /// No description provided for @clock_out_your_record.
  ///
  /// In en, this message translates to:
  /// **'Log your clock-out.'**
  String get clock_out_your_record;

  /// No description provided for @clock_in_server.
  ///
  /// In en, this message translates to:
  /// **'The clock-in is instantly saved on the server.'**
  String get clock_in_server;

  /// No description provided for @clock_out_server.
  ///
  /// In en, this message translates to:
  /// **'The clock-out is instantly saved on the server.'**
  String get clock_out_server;

  /// No description provided for @geolocation.
  ///
  /// In en, this message translates to:
  /// **'Geolocation'**
  String get geolocation;

  /// No description provided for @latitude_up.
  ///
  /// In en, this message translates to:
  /// **'LATITUDE'**
  String get latitude_up;

  /// No description provided for @longitude_up.
  ///
  /// In en, this message translates to:
  /// **'LONGITUDE'**
  String get longitude_up;

  /// No description provided for @precision.
  ///
  /// In en, this message translates to:
  /// **'Precision'**
  String get precision;

  /// No description provided for @detected_at.
  ///
  /// In en, this message translates to:
  /// **'Detected at'**
  String get detected_at;

  /// No description provided for @shift_notes_optional.
  ///
  /// In en, this message translates to:
  /// **'Shift notes (optional)'**
  String get shift_notes_optional;

  /// No description provided for @clock_in_out_notes.
  ///
  /// In en, this message translates to:
  /// **'Operational base, business travel, any additional notes...'**
  String get clock_in_out_notes;

  /// No description provided for @confirm_entry.
  ///
  /// In en, this message translates to:
  /// **'Confirm entry'**
  String get confirm_entry;

  /// No description provided for @confirm_exit.
  ///
  /// In en, this message translates to:
  /// **'Confirm exit'**
  String get confirm_exit;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @update_geolocation.
  ///
  /// In en, this message translates to:
  /// **'To record your entry, you must first update your geolocation. Click the \'Update\' button.'**
  String get update_geolocation;

  /// No description provided for @clock_in_recorded.
  ///
  /// In en, this message translates to:
  /// **'Clock-in recorded successfully'**
  String get clock_in_recorded;

  /// No description provided for @clock_out_recorded.
  ///
  /// In en, this message translates to:
  /// **'Clock-out recorded successfully'**
  String get clock_out_recorded;
}

class _MicheleLibLocalizationsDelegate extends LocalizationsDelegate<MicheleLibLocalizations> {
  const _MicheleLibLocalizationsDelegate();

  @override
  Future<MicheleLibLocalizations> load(Locale locale) {
    return SynchronousFuture<MicheleLibLocalizations>(lookupMicheleLibLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_MicheleLibLocalizationsDelegate old) => false;
}

MicheleLibLocalizations lookupMicheleLibLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return MicheleLibLocalizationsEn();
    case 'es':
      return MicheleLibLocalizationsEs();
    case 'it':
      return MicheleLibLocalizationsIt();
  }

  throw FlutterError(
    'MicheleLibLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
