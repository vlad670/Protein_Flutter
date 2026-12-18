import 'package:json_annotation/json_annotation.dart';

part 'stored_protein_dto.g.dart';

@JsonSerializable(createToJson: true)
final class StoredRelatedProteinDto {
  const StoredRelatedProteinDto({
    required this.accession,
    required this.name,
  });

  factory StoredRelatedProteinDto.fromJson(Map<String, dynamic> json) =>
      _$StoredRelatedProteinDtoFromJson(json);

  final String accession;
  final String name;

  Map<String, dynamic> toJson() => _$StoredRelatedProteinDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
final class StoredProteinDto {
  const StoredProteinDto({
    required this.accession,
    required this.entryName,
    required this.proteinName,
    required this.organism,
    required this.geneName,
    required this.sequence,
    this.related = const [],
  });

  factory StoredProteinDto.fromJson(Map<String, dynamic> json) =>
      _$StoredProteinDtoFromJson(json);

  final String accession;
  final String entryName;
  final String proteinName;
  final String organism;
  final String geneName;
  final String sequence;
  final List<StoredRelatedProteinDto> related;

  Map<String, dynamic> toJson() => _$StoredProteinDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
final class StoredProteinPageDto {
  const StoredProteinPageDto({
    required this.items,
    this.nextCursor,
  });

  factory StoredProteinPageDto.fromJson(Map<String, dynamic> json) =>
      _$StoredProteinPageDtoFromJson(json);

  final List<StoredProteinDto> items;
  final String? nextCursor;

  Map<String, dynamic> toJson() => _$StoredProteinPageDtoToJson(this);
}

@JsonSerializable(createToJson: true, explicitToJson: true)
final class StoredProteinDetailDto {
  const StoredProteinDetailDto({
    required this.mainProtein,
    this.relatedProteins = const [],
  });

  factory StoredProteinDetailDto.fromJson(Map<String, dynamic> json) =>
      _$StoredProteinDetailDtoFromJson(json);

  final StoredProteinDto mainProtein;
  final List<StoredProteinDto> relatedProteins;

  Map<String, dynamic> toJson() => _$StoredProteinDetailDtoToJson(this);
}
