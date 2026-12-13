import 'package:dio/dio.dart';
import 'package:protein/features/protein/data/dto/uniprot_entry_dto.dart';
import 'package:protein/features/protein/data/dto/uniprot_search_page_dto.dart';

final class ProteinApi {
  const ProteinApi(this._dio);

  final Dio _dio;

  Future<(UniProtSearchPageDto, String?)> searchProteins({
    required String query,
    int size = 20,
    String? cursor,
  }) async {
    final params = <String, Object>{
      'query': query,
      'format': 'json',
      'size': size,
      if (cursor != null && cursor.isNotEmpty) 'cursor': cursor,
    };
    final response = await _dio.get<Map<String, dynamic>>(
      '/uniprotkb/search',
      queryParameters: params,
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty response');
    }
    final nextCursor = _extractNextCursor(response.headers.value('link'));
    return (UniProtSearchPageDto.fromJson(data), nextCursor);
  }

  Future<UniProtEntryDto> getProtein(String accession) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/uniprotkb/$accession',
      queryParameters: const {'format': 'json'},
    );
    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty response');
    }
    return UniProtEntryDto.fromJson(data);
  }

  String? _extractNextCursor(String? linkHeader) {
    if (linkHeader == null || linkHeader.isEmpty) return null;
    final match = RegExp(r'<([^>]+)>;\s*rel="next"').firstMatch(linkHeader);
    final nextUrl = match?.group(1);
    if (nextUrl == null) return null;
    return Uri.tryParse(nextUrl)?.queryParameters['cursor'];
  }
}
