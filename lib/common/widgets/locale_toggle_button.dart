import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein/common/settings/locale_cubit.dart';
import 'package:protein/l10n/app_localizations.dart';

class LocaleToggleButton extends StatelessWidget {
  const LocaleToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final currentLocale = Localizations.localeOf(context);
    return IconButton(
      onPressed: () => context.read<LocaleCubit>().toggle(currentLocale),
      tooltip: AppLocalizations.of(context).actionToggleLocale,
      icon: const Icon(Icons.language),
    );
  }
}
