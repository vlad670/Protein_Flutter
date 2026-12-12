import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:protein/common/navigation/app_router.dart';
import 'package:protein/features/protein/domain/protein_model.dart';
import 'package:protein/features/protein/presentation/utils/protein_format.dart';
import 'package:protein/features/protein/presentation/view/widgets/card_surface.dart';
import 'package:protein/l10n/app_localizations.dart';

class ProteinCard extends StatelessWidget {
  const ProteinCard({super.key, required this.protein, this.onTap});

  final ProteinModel protein;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return CardSurface(
      onTap: onTap ?? () => context.push(AppRoutes.detail(protein.accession)),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                protein.displayName.substring(0, 1).toUpperCase(),
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  l10n.proteinAccession(protein.accession),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Text(
                  protein.proteinName,
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${protein.geneName} • ${protein.organism}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
