import SwiftUI

extension View {
    func listRowPlain() -> some View {
        listRowBackground(Color.clear)
            .listRowInsets(.init(top: 0, leading: 0, bottom: 0, trailing: 0))
    }
}

#Preview {
    List {
        Text("ROW 1")
            .listRowPlain()
        Text("ROW 2")
        Text("ROW 3")
    }
}
