// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Tagxi';

  @override
  String helloUser(String user) {
    return 'Salam, $user!';
  }

  @override
  String get changeLanguage => 'Dili dəyiş';

  @override
  String get counter => 'Sayğac';

  @override
  String get increment => 'Artır';

  @override
  String itemsCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count element',
      one: '1 element',
      zero: 'Element yoxdur',
    );
    return '$_temp0';
  }
}
