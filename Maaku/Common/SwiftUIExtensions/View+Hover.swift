import SwiftUI

extension View {
    func onHoverHighlighted() -> some View {
        modifier(OnHoverHighlightedModifier())
    }
}

struct OnHoverHighlightedModifier: ViewModifier {
    @State private var isHovering = false

    func body(content: Content) -> some View {
        content
            #if os(iOS)
                .hoverEffect(.highlight)
            #elseif os(macOS)
                .background(
                    isHovering ? Color.accentColor.opacity(0.1) : Color.clear,
                    in: .rect(cornerRadius: 16)
                )
                .onHover { hovering in
                    isHovering = hovering

                    if hovering {
                        NSCursor.pointingHand.push()
                    } else {
                        NSCursor.pop()
                    }
                }
            #endif
    }
}

#Preview {
    List {
        Text("Hover over me")
            .padding()
            .onHoverHighlighted()
        Text("Another row")
            .padding()
    }
}
