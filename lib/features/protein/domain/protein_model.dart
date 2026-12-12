final class RelatedProtein {
  const RelatedProtein({required this.accession, required this.name});

  final String accession;

  final String name;
}

final class ProteinModel {
  const ProteinModel({
    required this.accession,
    required this.entryName,
    required this.proteinName,
    required this.organism,
    required this.geneName,
    required this.sequence,
    required this.related,
  });

  final String accession;

  final String entryName;

  final String proteinName;

  final String organism;

  final String geneName;

  final String sequence;

  final List<RelatedProtein> related;
}

final class ProteinPage {
  const ProteinPage({
    required this.items,
    this.nextCursor,
    this.fromCache = false,
  });

  final List<ProteinModel> items;
  final String? nextCursor;
  final bool fromCache;
}

final class ProteinDetailData {
  const ProteinDetailData({
    required this.mainProtein,
    required this.relatedProteins,
    this.fromCache = false,
  });

  final ProteinModel mainProtein;
  final List<ProteinModel> relatedProteins;
  final bool fromCache;
}
