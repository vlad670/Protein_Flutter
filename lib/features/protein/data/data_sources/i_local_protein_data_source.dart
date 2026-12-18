import 'package:protein/features/protein/data/dto/stored_protein_dto.dart';

abstract interface class ILocalProteinDataSource {
  Future<StoredProteinPageDto?> getPage({String? cursor});

  Future<void> savePage({
    String? cursor,
    required StoredProteinPageDto page,
  });

  Future<StoredProteinDetailDto?> getDetail(String accession);

  Future<void> saveDetail(String accession, StoredProteinDetailDto detail);

  Future<List<StoredProteinDto>> getFavorites();

  Future<void> saveFavorites(List<StoredProteinDto> items);
}
