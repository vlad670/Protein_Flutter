import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein/common/settings/settings_storage.dart';

class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit(this._settings, {Locale? initialOverride})
    : super(initialOverride ?? _settings.locale);

  final SettingsStorage _settings;

  void toggle(Locale currentLocale) {
    final next = currentLocale.languageCode == 'ru'
        ? const Locale('en')
        : const Locale('ru');
    emit(next);
    _settings.setLocale(next);
  }
}
