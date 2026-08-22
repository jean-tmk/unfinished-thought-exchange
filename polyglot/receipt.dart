class NightReceipt {
  final int deposited, kept, linked;
  final DateTime issuedAt;
  const NightReceipt(this.deposited, this.kept, this.linked, this.issuedAt);
  String print() => '''UNFINISHED THOUGHT EXCHANGE
WINDOW 17 / CLOSING RECORD
--------------------------------
DEPOSITED  ${deposited.toString().padLeft(3, '0')}
KEPT       ${kept.toString().padLeft(3, '0')}
LINKED     ${linked.toString().padLeft(3, '0')}
--------------------------------
Please retain until this means something.''';
}
