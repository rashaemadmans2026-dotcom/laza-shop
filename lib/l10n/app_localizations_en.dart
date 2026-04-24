// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Laza Shop';

  @override
  String get signUp => 'Sign Up';

  @override
  String get fullName => 'Full Name';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get nameError => 'First letter must be capital';

  @override
  String get emailError => 'Invalid email format';

  @override
  String get passwordError => 'Password must be at least 6 characters';

  @override
  String get confirmPasswordError => 'Passwords do not match';

  @override
  String get accountCreated => 'Account created successfully';

  @override
  String get searchProduct => 'Search product...';

  @override
  String get addToCart => 'Add to Cart';

  @override
  String get addedToCart => 'Item added to cart';

  @override
  String get cart => 'Shopping Cart';

  @override
  String get totalPrice => 'Total Price';

  @override
  String get emptyCart => 'Your cart is empty';

  @override
  String get remove => 'Remove';

  @override
  String get errorOccurred => 'An error occurred, please try again';

  @override
  String get retry => 'Retry';

  @override
  String get themeMode => 'Theme Mode';

  @override
  String get language => 'Language';
}
