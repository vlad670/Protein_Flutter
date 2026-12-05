// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uniprot_search_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UniProtSearchPageDto _$UniProtSearchPageDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UniProtSearchPageDto', json, ($checkedConvert) {
  final val = UniProtSearchPageDto(
    results: $checkedConvert(
      'results',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => UniProtEntryDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
  );
  return val;
});
