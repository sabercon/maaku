import SwiftUI

extension Image {
    init?(data: Data) {
        #if os(iOS)
            if let image = UIImage(data: data) {
                self.init(uiImage: image)
            } else {
                return nil
            }
        #elseif os(macOS)
            if let image = NSImage(data: data) {
                self.init(nsImage: image)
            } else {
                return nil
            }
        #endif
    }

    func resizedToFit() -> some View {
        resizable()
            .scaledToFit()
    }

    func resizedToFill() -> some View {
        resizable()
            .scaledToFill()
    }
}
