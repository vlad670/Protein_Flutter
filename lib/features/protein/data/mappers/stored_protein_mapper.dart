import 'package:protein/features/protein/data/dto/stored_protein_dto.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

extension StoredProteinMapper on ProteinModel {
  StoredProteinDto toStored() => StoredProteinDto(
    accession: accession,
    entryName: entryName,
    proteinName: proteinName,
    organism: organism,
    geneName: geneName,
    sequence: sequence,
    related: [
      for (final item in related)
        StoredRelatedProteinDto(accession: item.accession, name: item.name),
    ],
  );
}

extension StoredProteinDtoMapper on StoredProteinDto {
  ProteinModel toModel() => ProteinModel(
    accession: accession,
    entryName: entryName,
    proteinName: proteinName,
    organism: organism,
    geneName: geneName,
    sequence: sequence,
    related: [
      for (final item in related)
        RelatedProtein(accession: item.accession, name: item.name),
    ],
  );
}

extension StoredProteinDetailMapper on ProteinDetailData {
  StoredProteinDetailDto toStored() => StoredProteinDetailDto(
    mainProtein: mainProtein.toStored(),
    relatedProteins: [for (final item in relatedProteins) item.toStored()],
  );
}

extension StoredProteinDetailDtoMapper on StoredProteinDetailDto {
  ProteinDetailData toModel({bool fromCache = true}) => ProteinDetailData(
    mainProtein: mainProtein.toModel(),
    relatedProteins: [for (final item in relatedProteins) item.toModel()],
    fromCache: fromCache,
  );
}
