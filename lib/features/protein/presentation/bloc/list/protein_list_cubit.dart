import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein/common/network/load_exception.dart';
import 'package:protein/features/protein/domain/i_protein_repository.dart';
import 'package:protein/features/protein/presentation/bloc/list/protein_list_state.dart';

class ProteinListCubit extends Cubit<ProteinListState> {
  ProteinListCubit(this._repository)
    : super(const ProteinListLoading(query: ''));

  final IProteinRepository _repository;

  static const Duration _searchDelay = Duration(milliseconds: 400);

  Timer? _searchTimer;

  Future<void> load() => _load('');

  Future<void> retry() => _load(state.query);

  void search(String query) {
    _searchTimer?.cancel();
    _searchTimer = Timer(_searchDelay, () => _load(query.trim()));
  }

  Future<void> loadMore() async {
    final current = state;
    if (current is! ProteinListLoaded ||
        !current.hasMore ||
        current.isLoadingMore) {
      return;
    }
    emit(
      ProteinListLoaded(
        query: current.query,
        items: current.items,
        nextCursor: current.nextCursor,
        fromCache: current.fromCache,
        isLoadingMore: true,
      ),
    );
    try {
      final page = await _repository.getProteins(
        query: current.query,
        cursor: current.nextCursor,
      );
      if (isClosed || state.query != current.query) return;
      final existingAccessions = {
        for (final item in current.items) item.accession,
      };
      final uniqueNext = [
        for (final item in page.items)
          if (existingAccessions.add(item.accession)) item,
      ];
      emit(
        ProteinListLoaded(
          query: current.query,
          items: [...current.items, ...uniqueNext],
          nextCursor: page.nextCursor,
          fromCache: current.fromCache || page.fromCache,
        ),
      );
    } on LoadException catch (error) {
      if (isClosed || state.query != current.query) return;
      emit(
        ProteinListLoaded(
          query: current.query,
          items: current.items,
          nextCursor: current.nextCursor,
          fromCache: current.fromCache,
          loadMoreError: error,
        ),
      );
    }
  }

  Future<void> _load(String query) async {
    emit(ProteinListLoading(query: query));
    try {
      final page = await _repository.getProteins(query: query);
      if (isClosed || state.query != query) return;
      emit(
        ProteinListLoaded(
          query: query,
          items: page.items,
          nextCursor: page.nextCursor,
          fromCache: page.fromCache,
        ),
      );
    } on LoadException catch (error) {
      if (isClosed || state.query != query) return;
      emit(ProteinListFailure(query: query, error: error));
    }
  }

  @override
  Future<void> close() {
    _searchTimer?.cancel();
    return super.close();
  }
}
