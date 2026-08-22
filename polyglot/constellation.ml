type point = { id : string; x : float; y : float }
type thread = { first : string; second : string; reason : string }
type constellation = { points : point list; threads : thread list }
let empty = { points = []; threads = [] }
let clamp value = Float.max 0.0 (Float.min 1.0 value)
let place field point = { field with points = { point with x = clamp point.x; y = clamp point.y } :: List.filter (fun p -> p.id <> point.id) field.points }
let connect field first second reason = if first = second then field else { field with threads = { first; second; reason } :: field.threads }
