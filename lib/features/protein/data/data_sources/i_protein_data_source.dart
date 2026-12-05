import 'package:protein/features/protein/data/dto/uniprot_entry_dto.dart';
import 'package:protein/features/protein/data/dto/uniprot_search_page_dto.dart';

abstract interface class IProteinDataSource {
  Future<(UniProtSearchPageDto, String?)> searchProteins({
    required String query,
    int size = 20,
    String? cursor,
  });

  Future<UniProtEntryDto> getProtein(String accession);
}
