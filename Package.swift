// swift-tools-version: 5.9
import PackageDescription
let package = Package(name: "UnfinishedThoughtExchange", platforms: [.macOS(.v13), .iOS(.v16)], products: [.library(name: "ExchangeCore", targets: ["ExchangeCore"])], targets: [.target(name: "ExchangeCore", path: "Sources")])
