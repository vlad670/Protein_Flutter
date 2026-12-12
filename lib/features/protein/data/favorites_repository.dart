import 'package:protein/common/platform/file_export.dart';
import 'package:protein/features/protein/data/data_sources/i_local_protein_data_source.dart';
import 'package:protein/features/protein/data/mappers/stored_protein_mapper.dart';
import 'package:protein/features/protein/domain/i_favorites_repository.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

final class FavoritesRepository implements IFavoritesRepository {
  const FavoritesRepository(this._local);

  final ILocalProteinDataSource _local;

  static const String _fileName = 'protein_favorites.csv';

  @override
  Future<List<ProteinModel>> getAll() async => [
    for (final item in await _local.getFavorites()) item.toModel(),
  ];

  @override
  Future<void> saveAll(List<ProteinModel> items) =>
      _local.saveFavorites([for (final item in items) item.toStored()]);

  @override
  Future<ExportResult> export(List<ProteinModel> items) {
    final lines = [
      'accession,entry_name,protein_name,gene,organism',
      for (final item in items)
        [
          _escapeCsv(item.accession),
          _escapeCsv(item.entryName),
          _escapeCsv(item.proteinName),
          _escapeCsv(item.geneName),
          _escapeCsv(item.organism),
        ].join(','),
    ];
    return exportTextFile(_fileName, '${lines.join('\n')}\n');
  }

  String _escapeCsv(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }
}
