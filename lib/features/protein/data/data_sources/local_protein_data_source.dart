import 'dart:convert';

import 'package:protein/features/protein/data/data_sources/i_local_protein_data_source.dart';
import 'package:protein/features/protein/data/dto/stored_protein_dto.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class LocalProteinDataSource implements ILocalProteinDataSource {
  LocalProteinDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const String _favoritesKey = 'favorites';
  static const String _firstPageKey = 'page_first';

  static String _pageKey(String? cursor) =>
      cursor == null || cursor.isEmpty ? _firstPageKey : 'page_$cursor';

  static String _detailKey(String accession) => 'detail_$accession';

  @override
  Future<StoredProteinPageDto?> getPage({String? cursor}) async {
    final json = await _prefs.getString(_pageKey(cursor));
    if (json == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return StoredProteinPageDto.fromJson(map);
    } on Object {
      return null;
    }
  }

  @override
  Future<void> savePage({
    String? cursor,
    required StoredProteinPageDto page,
  }) => _prefs.setString(_pageKey(cursor), jsonEncode(page.toJson()));

  @override
  Future<StoredProteinDetailDto?> getDetail(String accession) async {
    final json = await _prefs.getString(_detailKey(accession));
    if (json == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return StoredProteinDetailDto.fromJson(map);
    } on Object {
      return null;
    }
  }

  @override
  Future<void> saveDetail(String accession, StoredProteinDetailDto detail) =>
      _prefs.setString(_detailKey(accession), jsonEncode(detail.toJson()));

  @override
  Future<List<StoredProteinDto>> getFavorites() async =>
      await _readList(_favoritesKey) ?? [];

  @override
  Future<void> saveFavorites(List<StoredProteinDto> items) =>
      _writeList(_favoritesKey, items);

  Future<List<StoredProteinDto>?> _readList(String key) async {
    final json = await _prefs.getString(key);
    if (json == null) return null;
    try {
      final list = jsonDecode(json) as List<dynamic>;
      return [
        for (final item in list)
          StoredProteinDto.fromJson(item as Map<String, dynamic>),
      ];
    } on Object {
      return null;
    }
  }

  Future<void> _writeList(String key, List<StoredProteinDto> items) => _prefs
      .setString(key, jsonEncode([for (final item in items) item.toJson()]));
}
