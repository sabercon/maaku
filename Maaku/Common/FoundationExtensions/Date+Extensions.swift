import Foundation
import Playgrounds

nonisolated extension Date {
    static var currentTimeMillis: Int {
        Int(now.timeIntervalSince1970 * 1_000)
    }

    static var currentTimeMicro: Int {
        Int(now.timeIntervalSince1970 * 1_000_000)
    }
}

#Playground {
    _ = Date.now.timeIntervalSince1970
}
