import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein/common/widgets/app_scaffold.dart';
import 'package:protein/common/widgets/load_error_view.dart';
import 'package:protein/features/protein/domain/i_protein_repository.dart';
import 'package:protein/features/protein/domain/protein_model.dart';
import 'package:protein/features/protein/presentation/bloc/detail/protein_detail_bloc.dart';
import 'package:protein/features/protein/presentation/bloc/detail/protein_detail_event.dart';
import 'package:protein/features/protein/presentation/bloc/detail/protein_detail_state.dart';
import 'package:protein/features/protein/presentation/utils/protein_format.dart';
import 'package:protein/features/protein/presentation/view/widgets/cache_banner.dart';
import 'package:protein/features/protein/presentation/view/widgets/favorite_button.dart';
import 'package:protein/features/protein/presentation/view/widgets/related_row.dart';
import 'package:protein/features/protein/presentation/view/widgets/section.dart';
import 'package:protein/l10n/app_localizations.dart';

class ProteinDetailScreen extends StatelessWidget {
  const ProteinDetailScreen({super.key, required this.accession});

  final String accession;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProteinDetailBloc(context.read<IProteinRepository>())
            ..add(ProteinDetailOpened(accession)),
      child: AppScaffold(
        actions: [
          BlocBuilder<ProteinDetailBloc, ProteinDetailState>(
            builder: (context, state) => switch (state) {
              ProteinDetailLoaded(:final protein) => FavoriteButton(
                protein: protein,
              ),
              _ => const SizedBox.shrink(),
            },
          ),
        ],
        body: BlocBuilder<ProteinDetailBloc, ProteinDetailState>(
          builder: (context, state) => switch (state) {
            ProteinDetailLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            ProteinDetailNotFound(:final accession) => Center(
              child: Text(
                AppLocalizations.of(context).detailNotFound(accession),
              ),
            ),
            ProteinDetailFailure(:final accession, :final error) => Center(
              child: LoadErrorView(
                error: error,
                onRetry: () => context.read<ProteinDetailBloc>().add(
                  ProteinDetailRetried(accession),
                ),
              ),
            ),
            ProteinDetailLoaded(
              :final protein,
              :final relatedProteins,
              :final fromCache,
            ) =>
              _DetailContent(
                protein: protein,
                relatedProteins: relatedProteins,
                fromCache: fromCache,
              ),
          },
        ),
      ),
    );
  }
}

class _DetailContent extends StatelessWidget {
  const _DetailContent({
    required this.protein,
    required this.relatedProteins,
    required this.fromCache,
  });

  final ProteinModel protein;
  final List<ProteinModel> relatedProteins;
  final bool fromCache;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        if (fromCache) const CacheBanner(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 640),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              protein.displayName.substring(0, 1).toUpperCase(),
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.proteinAccession(protein.accession),
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                protein.displayName,
                                style: theme.textTheme.headlineMedium,
                              ),
                              Text(
                                protein.geneName,
                                style: theme.textTheme.titleMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Card(
                      elevation: 0,
                      color: theme.colorScheme.surfaceContainerHighest
                          .withValues(alpha: 0.5),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _InfoRow(
                              title: l10n.detailOrganism,
                              value: protein.organism,
                            ),
                            const SizedBox(height: 8),
                            _InfoRow(
                              title: l10n.detailProteinName,
                              value: protein.proteinName,
                            ),
                            const SizedBox(height: 8),
                            _InfoRow(
                              title: l10n.detailSequenceLength(
                                protein.sequence.length,
                              ),
                              value: '',
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Section(title: l10n.sectionSequence),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.3),
                        border: Border.all(
                          color: theme.colorScheme.outlineVariant,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        protein.sequence.isEmpty
                            ? l10n.noSequence
                            : _formatSequence(protein.sequence),
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontFamily: 'monospace',
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Section(title: l10n.sectionRelated),
                    const SizedBox(height: 12),
                    RelatedRow(relatedProteins: relatedProteins),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatSequence(String sequence) {
    final buffer = StringBuffer();
    for (int i = 0; i < sequence.length; i++) {
      if (i > 0 && i % 10 == 0) buffer.write(' ');
      buffer.write(sequence[i]);
    }
    return buffer.toString();
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.title, required this.value});

  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(child: Text(value, style: theme.textTheme.bodyMedium)),
      ],
    );
  }
}
