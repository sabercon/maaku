import SwiftUI

extension View {
    func _debug_background1() -> some View {
        background(Color.red)
    }

    func _debug_background2() -> some View {
        background(Color.green)
    }

    func _debug_background3() -> some View {
        background(Color.blue)
    }

    func _debug_stroke1() -> some View {
        border(Color.red)
    }

    func _debug_stroke2() -> some View {
        border(Color.green)
    }

    func _debug_stroke3() -> some View {
        border(Color.blue)
    }

    func framedSmall() -> some View {
        frame(width: 100, height: 100)
    }

    func framedMiddle() -> some View {
        frame(width: 200, height: 200)
    }

    func framedLarge() -> some View {
        frame(width: 400, height: 400)
    }

    func gradientTopDownBackground(_ color: Color) -> some View {
        background(
            LinearGradient(
                colors: [color.opacity(0), color.opacity(0.25), color.opacity(0.5)],
                startPoint: .top, endPoint: .bottom
            )
        )
    }

    func gradientBottomUpBackground(_ color: Color) -> some View {
        background(
            LinearGradient(
                colors: [color.opacity(0), color.opacity(0.25), color.opacity(0.5)],
                startPoint: .bottom, endPoint: .top
            )
        )
    }

    func visible(_ visible: Bool) -> some View {
        opacity(visible ? 1 : 0)
    }
}

#Preview {
    Text("TOP DOWN")
        .framedMiddle()
        .gradientTopDownBackground(.red)

    Text("BOTTOM UP")
        .framedMiddle()
        .gradientBottomUpBackground(.blue)
}
