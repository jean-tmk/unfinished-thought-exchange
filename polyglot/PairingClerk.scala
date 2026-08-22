package exchange
final case class Fragment(text: String, mood: String, ticket: String)
final case class Pairing(first: Fragment, second: Fragment, reason: String)
object PairingClerk {
  private val shared = Vector("weather", "door", "room", "light", "home", "remember", "tomorrow")
  def affinity(a: Fragment, b: Fragment): Int = shared.count(w => a.text.toLowerCase.contains(w) && b.text.toLowerCase.contains(w)) * 20 + (if a.mood == b.mood then 35 else 0)
  def pair(a: Fragment, b: Fragment): Pairing = {
    val word = shared.find(w => a.text.toLowerCase.contains(w) && b.text.toLowerCase.contains(w))
    Pairing(a, b, word.map(w => s"both keep returning to $w").getOrElse("carry compatible silences"))
  }
}
