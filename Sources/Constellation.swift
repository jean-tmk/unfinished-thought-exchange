import Foundation

public struct Constellation: Codable, Sendable {
    public struct Point: Codable, Hashable, Sendable { public let id: UUID; public var x, y: Double }
    public private(set) var points: [Point] = []
    public private(set) var connections: [Connection] = []
    public mutating func place(_ fragment: Fragment, x: Double, y: Double) {
        points.removeAll { $0.id == fragment.id }
        points.append(Point(id: fragment.id, x: min(1, max(0, x)), y: min(1, max(0, y))))
    }
    public mutating func join(_ connection: Connection) { connections.append(connection) }
    public func neighbors(of id: UUID) -> Set<UUID> {
        Set(connections.compactMap { $0.first == id ? $0.second : ($0.second == id ? $0.first : nil) })
    }
    public var density: Double {
        guard points.count > 1 else { return 0 }
        return Double(connections.count) / Double(points.count * (points.count - 1) / 2)
    }
}

public struct SessionArchive: Codable, Sendable {
    public var deposits: [Fragment] = [], keeps: [Fragment] = [], reactions: [UUID: FragmentMood] = [:]
    public var constellation = Constellation(); public let openedAt = Date()
    public mutating func recordDeposit(_ fragment: Fragment) { deposits.append(fragment) }
    public mutating func recordKeep(_ fragment: Fragment, reaction: FragmentMood?) {
        keeps.append(fragment); if let reaction { reactions[fragment.id] = reaction }
    }
    public var closingLine: String {
        if constellation.density > 0.5 { return "Tonight's fragments became unusually acquainted." }
        if keeps.count > deposits.count { return "You carried away more than you left." }
        if deposits.isEmpty { return "You visited without leaving evidence." }
        return "The bureau closed before reaching a conclusion."
    }
}
