import 'package:protein/features/protein/domain/protein_model.dart';

abstract interface class IProteinRepository {
  Future<ProteinPage> getProteins({String? query, String? cursor});

  Future<ProteinModel> getProteinByAccession(String accession);

  Future<ProteinDetailData> getProteinDetailData(String accession);
}
