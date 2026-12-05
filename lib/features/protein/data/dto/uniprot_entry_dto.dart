import 'package:json_annotation/json_annotation.dart';

part 'uniprot_entry_dto.g.dart';

@JsonSerializable(createToJson: false)
final class UniProtEntryDto {
  const UniProtEntryDto({
    required this.primaryAccession,
    this.uniProtkbId,
    this.proteinDescription,
    this.genes,
    this.organism,
    this.sequence,
    this.comments,
  });

  factory UniProtEntryDto.fromJson(Map<String, dynamic> json) =>
      _$UniProtEntryDtoFromJson(json);

  final String primaryAccession;
  final String? uniProtkbId;
  final ProteinDescriptionDto? proteinDescription;
  final List<GeneDto>? genes;
  final OrganismDto? organism;
  final SequenceDto? sequence;
  final List<CommentDto>? comments;
}

@JsonSerializable(createToJson: false)
final class ProteinDescriptionDto {
  const ProteinDescriptionDto({
    this.recommendedName,
    this.submissionNames,
  });

  factory ProteinDescriptionDto.fromJson(Map<String, dynamic> json) =>
      _$ProteinDescriptionDtoFromJson(json);

  final ProteinNameDto? recommendedName;
  final List<ProteinNameDto>? submissionNames;
}

@JsonSerializable(createToJson: false)
final class ProteinNameDto {
  const ProteinNameDto({this.fullName});

  factory ProteinNameDto.fromJson(Map<String, dynamic> json) =>
      _$ProteinNameDtoFromJson(json);

  final ValueDto? fullName;
}

@JsonSerializable(createToJson: false)
final class ValueDto {
  const ValueDto({required this.value});

  factory ValueDto.fromJson(Map<String, dynamic> json) =>
      _$ValueDtoFromJson(json);

  final String value;
}

@JsonSerializable(createToJson: false)
final class GeneDto {
  const GeneDto({this.geneName});

  factory GeneDto.fromJson(Map<String, dynamic> json) =>
      _$GeneDtoFromJson(json);

  final ValueDto? geneName;
}

@JsonSerializable(createToJson: false)
final class OrganismDto {
  const OrganismDto({this.scientificName, this.commonName});

  factory OrganismDto.fromJson(Map<String, dynamic> json) =>
      _$OrganismDtoFromJson(json);

  final String? scientificName;
  final String? commonName;
}

@JsonSerializable(createToJson: false)
final class SequenceDto {
  const SequenceDto({this.value, this.length});

  factory SequenceDto.fromJson(Map<String, dynamic> json) =>
      _$SequenceDtoFromJson(json);

  final String? value;
  final int? length;
}

@JsonSerializable(createToJson: false)
final class CommentDto {
  const CommentDto({this.commentType, this.interactions});

  factory CommentDto.fromJson(Map<String, dynamic> json) =>
      _$CommentDtoFromJson(json);

  final String? commentType;
  final List<InteractionDto>? interactions;
}

@JsonSerializable(createToJson: false)
final class InteractionDto {
  const InteractionDto({this.interactantOne, this.interactantTwo});

  factory InteractionDto.fromJson(Map<String, dynamic> json) =>
      _$InteractionDtoFromJson(json);

  final InteractantDto? interactantOne;
  final InteractantDto? interactantTwo;
}

@JsonSerializable(createToJson: false)
final class InteractantDto {
  const InteractantDto({this.uniProtKBAccession, this.geneName});

  factory InteractantDto.fromJson(Map<String, dynamic> json) =>
      _$InteractantDtoFromJson(json);

  final String? uniProtKBAccession;
  final String? geneName;
}
