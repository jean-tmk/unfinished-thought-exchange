namespace UnfinishedThoughtExchange
type Mood = Ache | Spark | Doorway | Weather | Memory
type Fragment = { Ticket: string; Text: string; Mood: Mood; Kept: bool }
module Archive =
    let keep fragment = { fragment with Kept = true }
    let unfinished (fragment: Fragment) = ["…"; "—"; "because"; "when"; "until"] |> List.exists fragment.Text.EndsWith
    let countByMood fragments = fragments |> List.countBy _.Mood |> Map.ofList
    let closingLine fragments = if List.isEmpty fragments then "No evidence was left." else "The bureau closed before reaching a conclusion."
