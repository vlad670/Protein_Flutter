import 'package:protein/common/network/load_exception.dart';
import 'package:protein/features/protein/domain/protein_model.dart';

sealed class ProteinDetailState {
  const ProteinDetailState();
}

final class ProteinDetailLoading extends ProteinDetailState {
  const ProteinDetailLoading();
}

final class ProteinDetailLoaded extends ProteinDetailState {
  const ProteinDetailLoaded(
    this.protein, {
    required this.relatedProteins,
    this.fromCache = false,
  });

  final ProteinModel protein;
  final List<ProteinModel> relatedProteins;
  final bool fromCache;
}

final class ProteinDetailNotFound extends ProteinDetailState {
  const ProteinDetailNotFound(this.accession);

  final String accession;
}

final class ProteinDetailFailure extends ProteinDetailState {
  const ProteinDetailFailure(this.accession, this.error);

  final String accession;
  final LoadException error;
}
