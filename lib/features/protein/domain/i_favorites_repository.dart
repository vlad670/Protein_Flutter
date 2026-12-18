import 'package:protein/common/platform/export_result.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

abstract interface class IFavoritesRepository {
  Future<List<ProteinModel>> getAll();

  Future<void> saveAll(List<ProteinModel> items);

  Future<ExportResult> export(List<ProteinModel> items);
}
