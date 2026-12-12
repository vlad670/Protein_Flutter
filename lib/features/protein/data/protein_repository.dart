import 'package:protein/common/network/load_exception.dart';
import 'package:protein/features/protein/data/data_sources/i_local_protein_data_source.dart';
import 'package:protein/features/protein/data/data_sources/i_protein_data_source.dart';
import 'package:protein/features/protein/data/mappers/protein_mapper.dart';
import 'package:protein/features/protein/data/mappers/stored_protein_mapper.dart';
import 'package:protein/features/protein/domain/i_protein_repository.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

final class ProteinRepository implements IProteinRepository {
  const ProteinRepository(this._network, this._local);

  final IProteinDataSource _network;
  final ILocalProteinDataSource _local;

  static const String _defaultQuery = 'reviewed:true AND organism_id:9606';
  static const int _pageSize = 20;

  @override
  Future<ProteinPage> getProteins({String? query, String? cursor}) async {
    final trimmed = query?.trim() ?? '';
    final isDefaultList = trimmed.isEmpty;
    final effectiveQuery = isDefaultList ? _defaultQuery : trimmed;
    try {
      final (pageDto, nextCursor) = await _network.searchProteins(
        query: effectiveQuery,
        size: _pageSize,
        cursor: cursor,
      );
      final items = [for (final dto in pageDto.results) dto.toModel()];
      if (isDefaultList) {
        await _local.savePage(
          cursor: cursor,
          items: [for (final item in items) item.toStored()],
        );
      }
      return ProteinPage(
        items: items,
        nextCursor: nextCursor,
        fromCache: false,
      );
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      if (!isDefaultList) rethrow;
      final cached = await _local.getPage(cursor: cursor);
      if (cached == null) rethrow;
      return ProteinPage(
        items: [for (final item in cached) item.toModel()],
        nextCursor: null,
        fromCache: true,
      );
    }
  }

  @override
  Future<ProteinModel> getProteinByAccession(String accession) async {
    final dto = await _network.getProtein(accession);
    return dto.toModel();
  }

  @override
  Future<ProteinDetailData> getProteinDetailData(String accession) async {
    try {
      final mainProtein = await getProteinByAccession(accession);
      final relatedResults = await Future.wait(
        mainProtein.related.map((link) async {
          try {
            return await getProteinByAccession(link.accession);
          } on LoadException {
            return null;
          }
        }),
      );
      final data = ProteinDetailData(
        mainProtein: mainProtein,
        relatedProteins: relatedResults.whereType<ProteinModel>().toList(),
        fromCache: false,
      );
      await _local.saveDetail(accession, data.toStored());
      return data;
    } on LoadException catch (error) {
      if (error is! NoConnectionException && error is! TimeoutLoadException) {
        rethrow;
      }
      final cachedDetail = await _local.getDetail(accession);
      if (cachedDetail != null) {
        return cachedDetail.toModel(fromCache: true);
      }
      final favorites = await _local.getFavorites();
      for (final fav in favorites) {
        if (fav.accession == accession) {
          return ProteinDetailData(
            mainProtein: fav.toModel(),
            relatedProteins: const [],
            fromCache: true,
          );
        }
      }
      rethrow;
    }
  }
}
