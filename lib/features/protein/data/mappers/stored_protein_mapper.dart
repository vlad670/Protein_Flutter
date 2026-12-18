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

extension StoredProteinPageMapper on ProteinPage {
  StoredProteinPageDto toStored() => StoredProteinPageDto(
    items: [for (final item in items) item.toStored()],
    nextCursor: nextCursor,
  );
}

extension StoredProteinPageDtoMapper on StoredProteinPageDto {
  ProteinPage toModel({bool fromCache = true}) => ProteinPage(
    items: [for (final item in items) item.toModel()],
    nextCursor: nextCursor,
    fromCache: fromCache,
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
