import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Каталог белков'**
  String get appTitle;

  /// No description provided for @actionToggleTheme.
  ///
  /// In ru, this message translates to:
  /// **'Переключить тему'**
  String get actionToggleTheme;

  /// No description provided for @proteinAccession.
  ///
  /// In ru, this message translates to:
  /// **'Accession: {accession}'**
  String proteinAccession(String accession);

  /// No description provided for @detailOrganism.
  ///
  /// In ru, this message translates to:
  /// **'Организм'**
  String get detailOrganism;

  /// No description provided for @detailProteinName.
  ///
  /// In ru, this message translates to:
  /// **'Название белка'**
  String get detailProteinName;

  /// No description provided for @detailSequenceLength.
  ///
  /// In ru, this message translates to:
  /// **'Длина: {length} АК'**
  String detailSequenceLength(int length);

  /// No description provided for @sectionSequence.
  ///
  /// In ru, this message translates to:
  /// **'Аминокислотная последовательность'**
  String get sectionSequence;

  /// No description provided for @sectionRelated.
  ///
  /// In ru, this message translates to:
  /// **'Связанные белки'**
  String get sectionRelated;

  /// No description provided for @detailNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Записи «{accession}» в каталоге нет'**
  String detailNotFound(String accession);

  /// No description provided for @pageNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Такой страницы нет'**
  String get pageNotFound;

  /// No description provided for @searchHint.
  ///
  /// In ru, this message translates to:
  /// **'Поиск по имени (например, ALPA)'**
  String get searchHint;

  /// No description provided for @actionClearSearch.
  ///
  /// In ru, this message translates to:
  /// **'Очистить поиск'**
  String get actionClearSearch;

  /// No description provided for @emptyRelated.
  ///
  /// In ru, this message translates to:
  /// **'Связанных белков не найдено.'**
  String get emptyRelated;

  /// No description provided for @nothingFound.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get nothingFound;

  /// No description provided for @systemError.
  ///
  /// In ru, this message translates to:
  /// **'Произошла системная ошибка'**
  String get systemError;

  /// No description provided for @noSequence.
  ///
  /// In ru, this message translates to:
  /// **'Последовательность отсутствует'**
  String get noSequence;

  /// No description provided for @errorNoConnection.
  ///
  /// In ru, this message translates to:
  /// **'Нет связи с сервером. Проверьте интернет'**
  String get errorNoConnection;

  /// No description provided for @errorTimeout.
  ///
  /// In ru, this message translates to:
  /// **'Сервер долго не отвечает'**
  String get errorTimeout;

  /// No description provided for @errorNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Такой записи нет'**
  String get errorNotFound;

  /// No description provided for @errorServer.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка сервера ({code})'**
  String errorServer(String code);

  /// No description provided for @errorBadResponse.
  ///
  /// In ru, this message translates to:
  /// **'Сервер прислал непонятный ответ'**
  String get errorBadResponse;

  /// No description provided for @actionRetry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get actionRetry;

  /// No description provided for @actionToggleLocale.
  ///
  /// In ru, this message translates to:
  /// **'Переключить язык'**
  String get actionToggleLocale;

  /// No description provided for @actionOpenFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Избранное'**
  String get actionOpenFavorites;

  /// No description provided for @actionAddFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Добавить в избранное'**
  String get actionAddFavorite;

  /// No description provided for @actionRemoveFavorite.
  ///
  /// In ru, this message translates to:
  /// **'Убрать из избранного'**
  String get actionRemoveFavorite;

  /// No description provided for @favoritesEmpty.
  ///
  /// In ru, this message translates to:
  /// **'В избранном пока пусто. Нажмите звезду на странице записи'**
  String get favoritesEmpty;

  /// No description provided for @cacheBanner.
  ///
  /// In ru, this message translates to:
  /// **'Нет связи с сервером. Показаны сохранённые данные'**
  String get cacheBanner;

  /// No description provided for @selectRecordHint.
  ///
  /// In ru, this message translates to:
  /// **'Выберите запись в списке'**
  String get selectRecordHint;

  /// No description provided for @actionExportFavorites.
  ///
  /// In ru, this message translates to:
  /// **'Экспортировать избранное'**
  String get actionExportFavorites;

  /// No description provided for @exportSavedTo.
  ///
  /// In ru, this message translates to:
  /// **'Файл сохранён: {path}'**
  String exportSavedTo(String path);

  /// No description provided for @exportDownloaded.
  ///
  /// In ru, this message translates to:
  /// **'Файл отдан браузеру, он в загрузках'**
  String get exportDownloaded;

  /// No description provided for @exportNotSupported.
  ///
  /// In ru, this message translates to:
  /// **'На этой платформе экспорт файла недоступен'**
  String get exportNotSupported;

  /// No description provided for @exportFailed.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось сохранить файл: {reason}'**
  String exportFailed(String reason);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
