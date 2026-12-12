import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein/common/navigation/app_router.dart';
import 'package:protein/common/network/dio_client.dart';
import 'package:protein/common/settings/locale_cubit.dart';
import 'package:protein/common/settings/settings_storage.dart';
import 'package:protein/common/theme/app_theme.dart';
import 'package:protein/common/theme/theme_cubit.dart';
import 'package:protein/features/protein/data/api/protein_api.dart';
import 'package:protein/features/protein/data/data_sources/local_protein_data_source.dart';
import 'package:protein/features/protein/data/data_sources/network_protein_data_source.dart';
import 'package:protein/features/protein/data/favorites_repository.dart';
import 'package:protein/features/protein/data/protein_repository.dart';
import 'package:protein/features/protein/domain/i_favorites_repository.dart';
import 'package:protein/features/protein/domain/i_protein_repository.dart';
import 'package:protein/features/protein/presentation/bloc/favorites/favorites_cubit.dart';
import 'package:protein/features/protein/presentation/bloc/list/protein_list_cubit.dart';
import 'package:protein/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class App extends StatelessWidget {
  const App({super.key, required this.settings, this.locale});

  final SettingsStorage settings;
  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    final local = LocalProteinDataSource(SharedPreferencesAsync());
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<IProteinRepository>(
          create: (_) => ProteinRepository(
            NetworkProteinDataSource(ProteinApi(DioClient.create())),
            local,
          ),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (_) => FavoritesRepository(local),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                ProteinListCubit(context.read<IProteinRepository>())..load(),
          ),
          BlocProvider(
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>())..load(),
          ),
          BlocProvider(create: (_) => ThemeCubit(settings)),
          BlocProvider(
            create: (_) => LocaleCubit(settings, initialOverride: locale),
          ),
        ],
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) => BlocBuilder<LocaleCubit, Locale?>(
            builder: (context, activeLocale) => MaterialApp.router(
              routerConfig: AppRoutes.router,
              onGenerateTitle: (context) =>
                  AppLocalizations.of(context).appTitle,
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: themeMode,
              locale: activeLocale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
            ),
          ),
        ),
      ),
    );
  }
}
