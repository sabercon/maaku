import Foundation

nonisolated enum Order {
    static var min: Int {
        -Date.currentTimeMicro
    }

    static var max: Int {
        Date.currentTimeMicro
    }
}
