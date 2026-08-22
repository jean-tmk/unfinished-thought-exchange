import Foundation

public enum FragmentMood: String, CaseIterable, Codable, Sendable {
    case ache, spark, doorway, weather, distance, memory, becoming, ordinary
}

public enum FragmentStatus: String, Codable, Sendable {
    case waiting, withdrawn, kept, returned, connected
}

public struct Fragment: Identifiable, Codable, Hashable, Sendable {
    public let id: UUID
    public let text: String
    public let mood: FragmentMood
    public let depositedAt: Date
    public var status: FragmentStatus
    public var annotations: [String]

    public init(text: String, mood: FragmentMood, date: Date = .now) {
        self.id = UUID(); self.text = text; self.mood = mood
        self.depositedAt = date; self.status = .waiting; self.annotations = []
    }

    public var isUnfinished: Bool {
        let endings = ["…", "—", "because", "when", "until", "unless", "but", "and"]
        return endings.contains { text.lowercased().trimmingCharacters(in: .whitespaces).hasSuffix($0) }
    }
}

public struct Connection: Identifiable, Codable, Hashable, Sendable {
    public let id: UUID
    public let first: UUID
    public let second: UUID
    public let reason: String
    public let madeAt: Date
    public init(_ first: UUID, _ second: UUID, reason: String) {
        id = UUID(); self.first = first; self.second = second
        self.reason = reason; madeAt = .now
    }
}

public actor NightWindow {
    private var waiting: [Fragment]
    private var withdrawn: Set<UUID> = []
    private var connections: [Connection] = []
    private var history: [UUID] = []

    public init(seed: [Fragment] = FragmentCorpus.fragments) { waiting = seed.shuffled() }

    public func deposit(_ rawText: String, mood: FragmentMood = .becoming) throws -> Fragment {
        let text = rawText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard text.count >= 8 else { throw ExchangeError.fragmentTooShort }
        guard text.count <= 180 else { throw ExchangeError.fragmentTooLong }
        guard !text.contains("http://") && !text.contains("https://") else { throw ExchangeError.linksNotAccepted }
        let fragment = Fragment(text: text, mood: mood)
        waiting.append(fragment)
        return fragment
    }

    public func draw(excluding own: UUID? = nil) throws -> Fragment {
        let candidates = waiting.indices.filter { index in
            let item = waiting[index]
            return item.id != own && !withdrawn.contains(item.id) && !history.suffix(6).contains(item.id)
        }
        guard let index = candidates.randomElement() else {
            history.removeAll()
            guard let fallback = waiting.indices.filter({ waiting[$0].id != own }).randomElement() else {
                throw ExchangeError.windowEmpty
            }
            return withdraw(at: fallback)
        }
        return withdraw(at: index)
    }

    private func withdraw(at index: Int) -> Fragment {
        var fragment = waiting[index]
        fragment.status = .withdrawn
        waiting[index] = fragment
        withdrawn.insert(fragment.id)
        history.append(fragment.id)
        return fragment
    }

    public func returnFragment(_ id: UUID) {
        withdrawn.remove(id)
        if let index = waiting.firstIndex(where: { $0.id == id }) { waiting[index].status = .returned }
    }

    public func keep(_ id: UUID, reaction: FragmentMood?) throws -> Fragment {
        guard let index = waiting.firstIndex(where: { $0.id == id }) else { throw ExchangeError.notFound }
        var item = waiting[index]; item.status = .kept
        if let reaction { item.annotations.append(reaction.rawValue) }
        waiting[index] = item; return item
    }

    public func connect(_ first: UUID, to second: UUID) throws -> Connection {
        guard first != second else { throw ExchangeError.cannotConnectToItself }
        guard waiting.contains(where: { $0.id == first }), waiting.contains(where: { $0.id == second }) else {
            throw ExchangeError.notFound
        }
        guard !connections.contains(where: { Set([$0.first, $0.second]) == Set([first, second]) }) else {
            throw ExchangeError.alreadyConnected
        }
        let pair = waiting.filter { $0.id == first || $0.id == second }
        let reason = PairingClerk.reason(for: pair[0], and: pair[1])
        let connection = Connection(first, second, reason: reason)
        connections.append(connection)
        for id in [first, second] { if let i = waiting.firstIndex(where: { $0.id == id }) { waiting[i].status = .connected } }
        return connection
    }

    public func receipt() -> ExchangeReceipt {
        ExchangeReceipt(deposited: waiting.count, waiting: waiting.filter { $0.status == .waiting }.count,
                        withdrawn: withdrawn.count, connections: connections.count, issuedAt: .now)
    }
}

public struct ExchangeReceipt: Codable, Sendable {
    public let deposited: Int, waiting: Int, withdrawn: Int, connections: Int
    public let issuedAt: Date
    public var printed: String {
        """
        UNFINISHED THOUGHT EXCHANGE / WINDOW 17
        ------------------------------------------------
        FRAGMENTS ON FILE: \(deposited)
        STILL WAITING:     \(waiting)
        CURRENTLY OUT:     \(withdrawn)
        CONNECTIONS:       \(connections)
        ------------------------------------------------
        Please retain until this means something.
        """
    }
}

public enum ExchangeError: LocalizedError {
    case fragmentTooShort, fragmentTooLong, linksNotAccepted, windowEmpty
    case notFound, cannotConnectToItself, alreadyConnected
    public var errorDescription: String? {
        switch self {
        case .fragmentTooShort: "The clerk needs at least a few more words."
        case .fragmentTooLong: "This thought is becoming suspiciously complete."
        case .linksNotAccepted: "The night window accepts thoughts, not destinations."
        case .windowEmpty: "Every fragment is out wandering."
        case .notFound: "That fragment has slipped behind the desk."
        case .cannotConnectToItself: "A fragment already knows itself."
        case .alreadyConnected: "The red thread is already there."
        }
    }
}

public enum PairingClerk {
    private static let reasons = [
        "interrupted by the same weather", "share an unnamed room", "remember the same impossible Tuesday",
        "both leave the porch light on", "pause at the same distance", "carry compatible silences",
        "were written in neighboring dreams", "refuse to arrive at matching conclusions"
    ]
    public static func reason(for first: Fragment, and second: Fragment) -> String {
        if first.mood == second.mood { return "share the same margin note: \(first.mood.rawValue)" }
        let seed = first.text.unicodeScalars.reduce(0) { $0 + Int($1.value) } + second.text.count
        return reasons[seed % reasons.count]
    }
}

public enum FragmentCorpus {
    public static let fragments: [Fragment] = entries.enumerated().map { index, text in
        Fragment(text: text, mood: FragmentMood.allCases[index % FragmentMood.allCases.count])
    }
    public static let entries = [
        "I left the porch light on because…", "Sometimes the quiet sounds exactly like—",
        "You said it was temporary, but the room…", "If I could return to one ordinary Tuesday…",
        "There is a version of me who never…", "The map ended where I expected to find…",
        "I kept the receipt in case someday…", "Nobody warned me that becoming would…",
        "At 2:17 in the morning, the ceiling…", "I almost understood what you meant when…",
        "The last train carried everything except…", "Perhaps home is only the place where…",
        "Before the rain, every window seemed to…", "I wrote your name and then the ink…",
        "The door was never locked; I simply…", "We agreed not to mention the summer when…",
        "Under the table, someone had carefully left…", "I used to believe that endings were…",
        "The photograph remembers more than I…", "By morning, the apology had turned into…",
        "Somewhere, my unfinished sentence is still…", "I knew it mattered because the smallest thing…",
        "What I meant to say before the music stopped…", "For years, the empty chair continued to…",
        "The first snow arrived carrying a rumor that…", "If the elevator had opened one floor earlier…",
        "Every blue envelope contained the same almost…", "I found tomorrow folded inside…",
        "We were careful not to wake the idea that…", "After everyone left, the glasses began to…",
        "It would have been easier if the garden had…", "The calendar refused to admit that…",
        "In another city, I might have remembered to…", "The answer waited patiently beneath…",
        "I mistook the sound of rain for someone…", "At the edge of the photograph there is…",
        "Nobody can agree on what happened after…", "The key fit perfectly, although…",
        "On the way home, the street rearranged…", "I promised not to keep the note unless…",
        "Every morning the mirror practiced saying…", "The book fell open to a page that…",
        "We called it coincidence until the third…", "There was nothing unusual about the box except…",
        "If memory had a waiting room, mine would…", "The message arrived years before I…",
        "I could have explained, but the light…", "One day the missing hour returned with…",
        "The wallpaper knew before any of us…", "I left a space in the sentence for…",
        "When the power came back, everything was…", "The smallest door in the house led to…",
        "I remember promising myself I would never…", "We took the long way because the short way…",
        "The stranger waved as though we had once…", "All winter, the red scarf waited for…",
        "At noon the shadows pointed toward…", "The receipt listed one item I had not…",
        "Nobody mentioned that the ocean had moved…", "I held my breath until the room decided…",
        "The last page was blank except for…", "In the dream, your voice sounded like…",
        "The suitcase was lighter after I added…", "We counted every stair except the one that…",
        "Behind the curtain, Tuesday was quietly…", "The radio repeated a sentence I had only…",
        "I kept walking until the familiar street…", "The note said to meet where the map…",
        "There were seven chairs and only six…", "The moon looked ordinary until it began…",
        "I thought forgetting would feel more like…", "The train paused between stations to…",
        "Every clock in the building disagreed about…", "What looked like dust turned out to be…",
        "I should have known from the way the birds…", "The hallway grew longer whenever we…",
        "Nobody opened the letter because the handwriting…", "I remember the color, though not the…",
        "The window fogged from the outside when…", "For one minute, the city seemed to…",
        "We found the missing afternoon beneath…", "The second knock sounded exactly like…",
        "I was almost home when the road…", "The empty frame continued displaying…",
        "A small part of the story remained under…", "The elevator button for thirteen only appeared when…",
        "Some promises are made entirely of…", "I had the answer until you asked…",
        "The room became quiet enough to hear…", "We never decided whether to call it…",
        "By then, the flowers had learned to…", "The address existed, but only on…",
        "At the bottom of the cup was…", "I woke with one sentence still…",
        "The old photograph changed whenever nobody…", "We arrived too late to witness…",
        "I left the ending beside the keys, but…", "The birds carried the rest of the message toward…"
    ]
}
