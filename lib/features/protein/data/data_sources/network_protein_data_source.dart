import 'package:dio/dio.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:protein/common/network/load_exception.dart';
import 'package:protein/features/protein/data/api/protein_api.dart';
import 'package:protein/features/protein/data/data_sources/i_protein_data_source.dart';
import 'package:protein/features/protein/data/dto/uniprot_entry_dto.dart';
import 'package:protein/features/protein/data/dto/uniprot_search_page_dto.dart';

final class NetworkProteinDataSource implements IProteinDataSource {
  const NetworkProteinDataSource(this._api);

  final ProteinApi _api;

  @override
  Future<(UniProtSearchPageDto, String?)> searchProteins({
    required String query,
    int size = 20,
    String? cursor,
  }) => _guard(
    () => _api.searchProteins(query: query, size: size, cursor: cursor),
  );

  @override
  Future<UniProtEntryDto> getProtein(String accession) =>
      _guard(() => _api.getProtein(accession));

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw _fromDio(error);
    } on CheckedFromJsonException {
      throw const BadResponseException();
    } on FormatException {
      throw const BadResponseException();
    }
  }

  LoadException _fromDio(DioException error) => switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.transformTimeout => const TimeoutLoadException(),
    DioExceptionType.badResponse when error.response?.statusCode == 404 =>
      const NotFoundException(),
    DioExceptionType.badResponse => ServerException(error.response?.statusCode),
    DioExceptionType.unknown when error.error is FormatException =>
      const BadResponseException(),
    DioExceptionType.connectionError ||
    DioExceptionType.badCertificate ||
    DioExceptionType.cancel ||
    DioExceptionType.unknown => const NoConnectionException(),
  };
}
