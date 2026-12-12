import 'package:flutter/material.dart';
import 'package:protein/common/layout/breakpoints.dart';
import 'package:protein/features/protein/presentation/view/protein_list_screen.dart';
import 'package:protein/l10n/app_localizations.dart';

class ProteinHomeScreen extends StatelessWidget {
  const ProteinHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Breakpoints.isExpanded(context)) return const ProteinListScreen();
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: Text(
          AppLocalizations.of(context).selectRecordHint,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
