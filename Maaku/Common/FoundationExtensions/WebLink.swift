import Foundation
import Playgrounds

nonisolated extension URL {
    var isWebLink: Bool {
        guard let scheme else { return false }

        return scheme.caseInsensitiveEquals("http")
            || scheme.caseInsensitiveEquals("https")
    }
}

nonisolated extension String {
    var isWebLink: Bool {
        URL(string: self)?.isWebLink ?? false
    }

    var detectedWebLinks: [String] {
        let detector = try! NSDataDetector(types: NSTextCheckingResult.CheckingType.link.rawValue)
        let range = NSRange(location: 0, length: self.utf16.count)

        return detector.matches(in: self, options: [], range: range)
            .compactMap { Range($0.range, in: self) }
            .map { String(self[$0]) }
            .filter { $0.isWebLink }
    }

    var detectedWebLink: String? {
        detectedWebLinks.first
    }
}

#Playground {
    _ = "http://example.com".detectedWebLinks
    _ = "https://example.com".detectedWebLinks
    _ = "HTTP://example.com".detectedWebLinks
    _ = "Http://example.com".detectedWebLinks
    _ = "test http://example.com test https://example.com test".detectedWebLinks
    _ = "httpss://example.com".detectedWebLinks
    _ = "example.com".detectedWebLinks
}
