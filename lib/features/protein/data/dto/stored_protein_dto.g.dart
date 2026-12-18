// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_protein_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredRelatedProteinDto _$StoredRelatedProteinDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredRelatedProteinDto', json, ($checkedConvert) {
  final val = StoredRelatedProteinDto(
    accession: $checkedConvert('accession', (v) => v as String),
    name: $checkedConvert('name', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$StoredRelatedProteinDtoToJson(
  StoredRelatedProteinDto instance,
) => <String, dynamic>{'accession': instance.accession, 'name': instance.name};

StoredProteinDto _$StoredProteinDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredProteinDto', json, ($checkedConvert) {
      final val = StoredProteinDto(
        accession: $checkedConvert('accession', (v) => v as String),
        entryName: $checkedConvert('entryName', (v) => v as String),
        proteinName: $checkedConvert('proteinName', (v) => v as String),
        organism: $checkedConvert('organism', (v) => v as String),
        geneName: $checkedConvert('geneName', (v) => v as String),
        sequence: $checkedConvert('sequence', (v) => v as String),
        related: $checkedConvert(
          'related',
          (v) =>
              (v as List<dynamic>?)
                  ?.map(
                    (e) => StoredRelatedProteinDto.fromJson(
                      e as Map<String, dynamic>,
                    ),
                  )
                  .toList() ??
              const [],
        ),
      );
      return val;
    });

Map<String, dynamic> _$StoredProteinDtoToJson(StoredProteinDto instance) =>
    <String, dynamic>{
      'accession': instance.accession,
      'entryName': instance.entryName,
      'proteinName': instance.proteinName,
      'organism': instance.organism,
      'geneName': instance.geneName,
      'sequence': instance.sequence,
      'related': instance.related.map((e) => e.toJson()).toList(),
    };

StoredProteinPageDto _$StoredProteinPageDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredProteinPageDto', json, ($checkedConvert) {
  final val = StoredProteinPageDto(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => StoredProteinDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
  );
  return val;
});

Map<String, dynamic> _$StoredProteinPageDtoToJson(
  StoredProteinPageDto instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': instance.nextCursor,
};

StoredProteinDetailDto _$StoredProteinDetailDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('StoredProteinDetailDto', json, ($checkedConvert) {
  final val = StoredProteinDetailDto(
    mainProtein: $checkedConvert(
      'mainProtein',
      (v) => StoredProteinDto.fromJson(v as Map<String, dynamic>),
    ),
    relatedProteins: $checkedConvert(
      'relatedProteins',
      (v) =>
          (v as List<dynamic>?)
              ?.map((e) => StoredProteinDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    ),
  );
  return val;
});

Map<String, dynamic> _$StoredProteinDetailDtoToJson(
  StoredProteinDetailDto instance,
) => <String, dynamic>{
  'mainProtein': instance.mainProtein.toJson(),
  'relatedProteins': instance.relatedProteins.map((e) => e.toJson()).toList(),
};
