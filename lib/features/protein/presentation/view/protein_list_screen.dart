import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:protein/common/navigation/app_router.dart';
import 'package:protein/common/widgets/app_scaffold.dart';
import 'package:protein/common/widgets/load_error_view.dart';
import 'package:protein/features/protein/presentation/bloc/list/protein_list_cubit.dart';
import 'package:protein/features/protein/presentation/bloc/list/protein_list_state.dart';
import 'package:protein/features/protein/presentation/view/widgets/cache_banner.dart';
import 'package:protein/features/protein/presentation/view/widgets/protein_card.dart';
import 'package:protein/features/protein/presentation/view/widgets/search_field.dart';
import 'package:protein/l10n/app_localizations.dart';

class ProteinListScreen extends StatelessWidget {
  const ProteinListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProteinListCubit>();
    return AppScaffold(
      actions: [
        IconButton(
          onPressed: () => context.push(AppRoutes.favorites),
          tooltip: AppLocalizations.of(context).actionOpenFavorites,
          icon: const Icon(Icons.star),
        ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: SearchField(onChanged: cubit.search),
          ),
          BlocSelector<ProteinListCubit, ProteinListState, bool>(
            selector: (state) => state is ProteinListLoaded && state.fromCache,
            builder: (context, fromCache) =>
                fromCache ? const CacheBanner() : const SizedBox.shrink(),
          ),
          Expanded(
            child: BlocBuilder<ProteinListCubit, ProteinListState>(
              builder: (context, state) => switch (state) {
                ProteinListLoading() => const Center(
                  child: CircularProgressIndicator(),
                ),
                ProteinListFailure(:final error) => Center(
                  child: LoadErrorView(error: error, onRetry: cubit.retry),
                ),
                ProteinListLoaded(:final items) when items.isEmpty => Center(
                  child: Text(
                    AppLocalizations.of(context).nothingFound,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                ProteinListLoaded() => _ProteinList(state: state),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProteinList extends StatefulWidget {
  const _ProteinList({required this.state});

  final ProteinListLoaded state;

  @override
  State<_ProteinList> createState() => _ProteinListState();
}

class _ProteinListState extends State<_ProteinList> {
  late final ScrollController _controller;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_controller.position.extentAfter < 240) {
      context.read<ProteinListCubit>().loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final showFooter = state.isLoadingMore || state.loadMoreError != null;
    return ListView.separated(
      controller: _controller,
      padding: const EdgeInsets.all(16),
      itemCount: state.items.length + (showFooter ? 1 : 0),
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) => index < state.items.length
          ? ProteinCard(
              protein: state.items[index],
              onTap: () =>
                  context.go(AppRoutes.detail(state.items[index].accession)),
            )
          : _Footer(state: state),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.state});

  final ProteinListLoaded state;

  @override
  Widget build(BuildContext context) {
    final error = state.loadMoreError;
    return Center(
      child: error == null
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            )
          : LoadErrorView(
              error: error,
              onRetry: context.read<ProteinListCubit>().loadMore,
            ),
    );
  }
}
