import Foundation

nonisolated extension Date {
    static var currentTimeMillis: Int {
        Int(now.timeIntervalSince1970 * 1_000)
    }

    static var currentTimeMicro: Int {
        Int(now.timeIntervalSince1970 * 1_000_000)
    }
}
