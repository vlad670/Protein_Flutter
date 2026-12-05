sealed class ProteinDetailEvent {
  const ProteinDetailEvent(this.accession);

  final String accession;
}

final class ProteinDetailOpened extends ProteinDetailEvent {
  const ProteinDetailOpened(super.accession);
}

final class ProteinDetailRetried extends ProteinDetailEvent {
  const ProteinDetailRetried(super.accession);
}
