import Foundation

nonisolated extension String {
    func caseInsensitiveEquals<T: StringProtocol>(_ aString: T) -> Bool {
        self.caseInsensitiveCompare(aString) == .orderedSame
    }

    func localizedCaseInsensitiveEquals<T: StringProtocol>(_ aString: T) -> Bool {
        self.localizedCaseInsensitiveCompare(aString) == .orderedSame
    }
}
