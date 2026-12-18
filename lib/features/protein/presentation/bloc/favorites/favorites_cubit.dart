import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:protein/common/platform/export_result.dart';
import 'package:protein/features/protein/domain/i_favorites_repository.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

class FavoritesCubit extends Cubit<List<ProteinModel>> {
  FavoritesCubit(this._repository) : super(const []);

  final IFavoritesRepository _repository;

  Future<void> load() async {
    final items = await _repository.getAll();
    if (!isClosed) emit(items);
  }

  bool contains(String accession) =>
      state.any((item) => item.accession == accession);

  Future<void> toggle(ProteinModel protein) async {
    final next = contains(protein.accession)
        ? [
            for (final item in state)
              if (item.accession != protein.accession) item,
          ]
        : [...state, protein];
    emit(next);
    await _repository.saveAll(next);
  }

  Future<ExportResult> export() => _repository.export(state);
}
