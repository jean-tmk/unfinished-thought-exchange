import tables, options, strutils
type Reaction* = enum smallAche, spark, openDoor
type MarginLedger* = Table[string, Reaction]
proc annotate*(ledger: var MarginLedger, ticket: string, reaction: Reaction) = ledger[ticket] = reaction
proc readAnnotation*(ledger: MarginLedger, ticket: string): Option[Reaction] =
  if ledger.hasKey(ticket): some(ledger[ticket]) else: none(Reaction)
proc display*(reaction: Reaction): string = ($reaction).multiReplace(("smallAche", "a small ache"), ("openDoor", "an open door"))
