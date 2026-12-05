// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'uniprot_entry_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UniProtEntryDto _$UniProtEntryDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UniProtEntryDto', json, ($checkedConvert) {
  final val = UniProtEntryDto(
    primaryAccession: $checkedConvert('primaryAccession', (v) => v as String),
    uniProtkbId: $checkedConvert('uniProtkbId', (v) => v as String?),
    proteinDescription: $checkedConvert(
      'proteinDescription',
      (v) => v == null
          ? null
          : ProteinDescriptionDto.fromJson(v as Map<String, dynamic>),
    ),
    genes: $checkedConvert(
      'genes',
      (v) => (v as List<dynamic>?)
          ?.map((e) => GeneDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    organism: $checkedConvert(
      'organism',
      (v) => v == null ? null : OrganismDto.fromJson(v as Map<String, dynamic>),
    ),
    sequence: $checkedConvert(
      'sequence',
      (v) => v == null ? null : SequenceDto.fromJson(v as Map<String, dynamic>),
    ),
    comments: $checkedConvert(
      'comments',
      (v) => (v as List<dynamic>?)
          ?.map((e) => CommentDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

ProteinDescriptionDto _$ProteinDescriptionDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProteinDescriptionDto', json, ($checkedConvert) {
  final val = ProteinDescriptionDto(
    recommendedName: $checkedConvert(
      'recommendedName',
      (v) =>
          v == null ? null : ProteinNameDto.fromJson(v as Map<String, dynamic>),
    ),
    submissionNames: $checkedConvert(
      'submissionNames',
      (v) => (v as List<dynamic>?)
          ?.map((e) => ProteinNameDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

ProteinNameDto _$ProteinNameDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ProteinNameDto', json, ($checkedConvert) {
      final val = ProteinNameDto(
        fullName: $checkedConvert(
          'fullName',
          (v) =>
              v == null ? null : ValueDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

ValueDto _$ValueDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ValueDto', json, ($checkedConvert) {
      final val = ValueDto(value: $checkedConvert('value', (v) => v as String));
      return val;
    });

GeneDto _$GeneDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('GeneDto', json, ($checkedConvert) {
      final val = GeneDto(
        geneName: $checkedConvert(
          'geneName',
          (v) =>
              v == null ? null : ValueDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

OrganismDto _$OrganismDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('OrganismDto', json, ($checkedConvert) {
      final val = OrganismDto(
        scientificName: $checkedConvert('scientificName', (v) => v as String?),
        commonName: $checkedConvert('commonName', (v) => v as String?),
      );
      return val;
    });

SequenceDto _$SequenceDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('SequenceDto', json, ($checkedConvert) {
      final val = SequenceDto(
        value: $checkedConvert('value', (v) => v as String?),
        length: $checkedConvert('length', (v) => (v as num?)?.toInt()),
      );
      return val;
    });

CommentDto _$CommentDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CommentDto', json, ($checkedConvert) {
      final val = CommentDto(
        commentType: $checkedConvert('commentType', (v) => v as String?),
        interactions: $checkedConvert(
          'interactions',
          (v) => (v as List<dynamic>?)
              ?.map((e) => InteractionDto.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

InteractionDto _$InteractionDtoFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('InteractionDto', json, ($checkedConvert) {
  final val = InteractionDto(
    interactantOne: $checkedConvert(
      'interactantOne',
      (v) =>
          v == null ? null : InteractantDto.fromJson(v as Map<String, dynamic>),
    ),
    interactantTwo: $checkedConvert(
      'interactantTwo',
      (v) =>
          v == null ? null : InteractantDto.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

InteractantDto _$InteractantDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('InteractantDto', json, ($checkedConvert) {
      final val = InteractantDto(
        uniProtKBAccession: $checkedConvert(
          'uniProtKBAccession',
          (v) => v as String?,
        ),
        geneName: $checkedConvert('geneName', (v) => v as String?),
      );
      return val;
    });
