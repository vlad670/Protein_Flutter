import 'package:protein/common/network/load_exception.dart';
import 'package:protein/features/protein/data/data_sources/i_protein_data_source.dart';
import 'package:protein/features/protein/data/mappers/protein_mapper.dart';
import 'package:protein/features/protein/domain/i_protein_repository.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

final class ProteinRepository implements IProteinRepository {
  const ProteinRepository(this._dataSource);

  final IProteinDataSource _dataSource;

  static const String _defaultQuery = 'reviewed:true AND organism_id:9606';
  static const int _pageSize = 20;

  @override
  Future<ProteinPage> getProteins({String? query, String? cursor}) async {
    final trimmed = query?.trim() ?? '';
    final effectiveQuery = trimmed.isEmpty ? _defaultQuery : trimmed;
    final (pageDto, nextCursor) = await _dataSource.searchProteins(
      query: effectiveQuery,
      size: _pageSize,
      cursor: cursor,
    );
    return ProteinPage(
      items: [for (final dto in pageDto.results) dto.toModel()],
      nextCursor: nextCursor,
    );
  }

  @override
  Future<ProteinModel> getProteinByAccession(String accession) async {
    final dto = await _dataSource.getProtein(accession);
    return dto.toModel();
  }

  @override
  Future<ProteinDetailData> getProteinDetailData(String accession) async {
    final mainProtein = await getProteinByAccession(accession);
    final relatedResults = await Future.wait(
      mainProtein.related.map((link) async {
        try {
          return await getProteinByAccession(link.accession);
        } on NotFoundException {
          return null;
        }
      }),
    );
    return ProteinDetailData(
      mainProtein: mainProtein,
      relatedProteins: relatedResults.whereType<ProteinModel>().toList(),
    );
  }
}
