import 'package:protein/common/network/load_exception.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

sealed class ProteinListState {
  const ProteinListState({required this.query});

  final String query;
}

final class ProteinListLoading extends ProteinListState {
  const ProteinListLoading({required super.query});
}

final class ProteinListLoaded extends ProteinListState {
  const ProteinListLoaded({
    required super.query,
    required this.items,
    this.nextCursor,
    this.fromCache = false,
    this.isLoadingMore = false,
    this.loadMoreError,
  });

  final List<ProteinModel> items;
  final String? nextCursor;
  final bool fromCache;
  final bool isLoadingMore;
  final LoadException? loadMoreError;

  bool get hasMore => nextCursor != null && nextCursor!.isNotEmpty;
}

final class ProteinListFailure extends ProteinListState {
  const ProteinListFailure({required super.query, required this.error});

  final LoadException error;
}
