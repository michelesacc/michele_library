// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'lib_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class MicheleLibLocalizationsEn extends MicheleLibLocalizations {
  MicheleLibLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_name => 'Michele Library';

  @override
  String get home => 'Home';

  @override
  String get ok => 'Ok';

  @override
  String get force_login => 'You must log in to use the app';

  @override
  String get login => 'Login';

  @override
  String get logout => 'Logout';

  @override
  String get account_login => 'Log in to your account';

  @override
  String get enter_company_credentials => 'Enter your company credentials to continue';

  @override
  String get welcome => 'Welcome';

  @override
  String get settings => 'Settings';

  @override
  String get privacy => 'Privacy';

  @override
  String get read_privacy => 'Read the privacy statement';

  @override
  String get terms_and_conditions => 'Terms and Conditions';

  @override
  String get read_terms_and_conditions => 'Read the general terms and conditions of use';

  @override
  String get version => 'Version';

  @override
  String get force_access => 'Unauthorized user.\n\nA request has been sent to the support team.\n\nPlease wait...';

  @override
  String get user_list => 'List of users';

  @override
  String get enable_user => 'Enable user';

  @override
  String get admin => 'Admin';

  @override
  String get car_list => 'List of cars';

  @override
  String get no_user_car => 'No car found.\n\nAsk technical support to add your car.';

  @override
  String get no_car => 'No cars found.\n\nUse the \'+\' button to add one.';

  @override
  String get company_up => 'Company';

  @override
  String get company => 'company';

  @override
  String get add_company => 'Add company';

  @override
  String get enter_company_hint => 'Enter the company name';

  @override
  String add_a_new(String value) {
    return 'Add a new $value';
  }

  @override
  String get save => 'Save';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get email_address => 'Email address';

  @override
  String get password => 'Password';

  @override
  String get empty_password_error => 'Please enter your password';

  @override
  String get empty_email_error => 'Please enter an email address';

  @override
  String get invalid_email_error => 'Please enter a valid email address';

  @override
  String get password_email_error =>
      'Incorrect email and/or password. Please double-check the information you entered and try again.';

  @override
  String get warning => 'Warning';

  @override
  String get leave_app_description => 'Are you sure you want to leave the app?';

  @override
  String get never_mind => 'Never mind';

  @override
  String get leave => 'Leave';

  @override
  String get cancel => 'Cancel';

  @override
  String get information => 'Information';

  @override
  String get mock_location => 'A simulated geolocation has been detected. It is not possible to proceed with saving.';

  @override
  String get location_denied => 'We cannot access your location if you deny permission.';

  @override
  String get location_permanently_denied =>
      'Location permissions are required to access your location. Open the app settings to enable them.';

  @override
  String get operation_error => 'There was an error while saving. Please try again.';

  @override
  String get clock_in_out => 'Clock In/Out';

  @override
  String get clock_in_out_manage => 'You can now manage your clocking in/out directly using the button below';

  @override
  String get clock_in_out_presence => 'Attendance clocking';

  @override
  String get clock_in_out_record => 'Record your workday start and end times, with location tracking.';

  @override
  String get clock_in_your_record_ready => 'Ready to start your shift';

  @override
  String get clock_in_your_record_ready_description =>
      'Record your clock-in time when you start and your clock-out time when you finish work.';

  @override
  String clock_in_out_timing(String value) {
    return 'You have already worked today: $value hours.';
  }

  @override
  String clock_in_recorded_timing(String value) {
    return 'Entry recorded at: $value';
  }

  @override
  String get clock_in_your_record => 'Log your clock-in.';

  @override
  String get clock_out_your_record_ready => 'Work shift in progress';

  @override
  String get clock_out_your_record => 'Log your clock-out.';

  @override
  String get clock_in_server => 'The clock-in is instantly saved on the server.';

  @override
  String get clock_out_server => 'The clock-out is instantly saved on the server.';

  @override
  String get geolocation => 'Geolocation';

  @override
  String get latitude_up => 'LATITUDE';

  @override
  String get longitude_up => 'LONGITUDE';

  @override
  String get precision => 'Precision';

  @override
  String get detected_at => 'Detected at';

  @override
  String get shift_notes_optional => 'Shift notes (optional)';

  @override
  String get clock_in_out_notes => 'Operational base, business travel, any additional notes...';

  @override
  String get confirm_entry => 'Confirm entry';

  @override
  String get confirm_exit => 'Confirm exit';

  @override
  String get update => 'Update';

  @override
  String get update_geolocation =>
      'To record your entry, you must first update your geolocation. Click the \'Update\' button.';

  @override
  String get clock_in_recorded => 'Clock-in recorded successfully';

  @override
  String get clock_out_recorded => 'Clock-out recorded successfully';
}
