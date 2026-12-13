import 'package:protein/features/protein/data/dto/uniprot_entry_dto.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

extension UniProtEntryDtoMapper on UniProtEntryDto {
  ProteinModel toModel() {
    final resolvedEntryName = uniProtkbId ?? primaryAccession;
    final resolvedProteinName =
        proteinDescription?.recommendedName?.fullName?.value ??
        proteinDescription?.submissionNames?.firstOrNull?.fullName?.value ??
        resolvedEntryName;
    final scientificName = organism?.scientificName ?? '';
    final commonName = organism?.commonName;
    final resolvedOrganism = commonName != null && commonName.isNotEmpty
        ? '$scientificName ($commonName)'
        : scientificName;
    final resolvedGeneName = genes?.firstOrNull?.geneName?.value ?? '';

    return ProteinModel(
      accession: primaryAccession,
      entryName: resolvedEntryName,
      proteinName: resolvedProteinName,
      organism: resolvedOrganism,
      geneName: resolvedGeneName,
      sequence: sequence?.value ?? '',
      related: _extractRelated(),
    );
  }

  List<RelatedProtein> _extractRelated() {
    final result = <RelatedProtein>[];
    final seen = <String>{primaryAccession};

    for (final comment in comments ?? const <CommentDto>[]) {
      if (comment.commentType != 'INTERACTION') continue;
      for (final interaction in comment.interactions ?? const <InteractionDto>[]) {
        final participants = [
          interaction.interactantOne,
          interaction.interactantTwo,
        ];
        for (final participant in participants) {
          final rawAccession = participant?.uniProtKBAccession;
          if (rawAccession == null || rawAccession.isEmpty) continue;
          final cleanAccession = rawAccession.split('-').first;
          if (seen.add(cleanAccession)) {
            result.add(
              RelatedProtein(
                accession: cleanAccession,
                name: participant?.geneName ?? cleanAccession,
              ),
            );
            if (result.length >= 8) return result;
          }
        }
      }
    }
    return result;
  }
}
