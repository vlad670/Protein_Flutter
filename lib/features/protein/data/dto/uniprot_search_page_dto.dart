import 'package:json_annotation/json_annotation.dart';
import 'package:protein/features/protein/data/dto/uniprot_entry_dto.dart';

part 'uniprot_search_page_dto.g.dart';

@JsonSerializable(createToJson: false)
final class UniProtSearchPageDto {
  const UniProtSearchPageDto({this.results = const []});

  factory UniProtSearchPageDto.fromJson(Map<String, dynamic> json) =>
      _$UniProtSearchPageDtoFromJson(json);

  final List<UniProtEntryDto> results;
}
