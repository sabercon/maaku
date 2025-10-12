import SwiftUI

#if os(iOS)
    import SafariServices

    struct SafariView: View {
        private let url: URL

        init(url: URL) {
            self.url = url
        }

        var body: some View {
            ControllerWrapper(url: url)
                .ignoresSafeArea()
        }

        private struct ControllerWrapper: UIViewControllerRepresentable {
            let url: URL

            func makeUIViewController(context: Context) -> SFSafariViewController {
                return SFSafariViewController(url: url)
            }

            func updateUIViewController(
                _ uiViewController: SFSafariViewController, context: Context
            ) {
                // No update needed
            }
        }
    }

    @Observable class SafariModal: ModalControl {
        private var urlPresented: IdentifiableWrapper<URL>?

        func open(url: URL) {
            if url.isWebLink {
                urlPresented = IdentifiableWrapper(url)
            }
        }

        struct Button<Label: View>: View {
            private let destination: URL
            private let label: Label

            @Environment(SafariModal.self) private var control

            init(destination: URL, @ViewBuilder label: () -> Label) {
                self.destination = destination
                self.label = label()
            }

            var body: some View {
                SwiftUI.Button {
                    control.open(url: destination)
                } label: {
                    label
                }
            }
        }

        var setup: some ViewModifier {
            Setup(control: self)
        }

        private struct Setup: ViewModifier {
            @Bindable var control: SafariModal

            func body(content: Content) -> some View {
                content.fullScreenCover(item: $control.urlPresented) {
                    SafariView(url: $0.id)
                }
            }
        }
    }
#elseif os(macOS)
    class SafariModal: EmptyModalControl {
        struct Button<Label: View>: View {
            private let destination: URL
            private let label: Label

            init(destination: URL, @ViewBuilder label: () -> Label) {
                self.destination = destination
                self.label = label()
            }

            var body: some View {
                Link(destination: destination) {
                    label
                }
            }
        }
    }
#endif

#Preview {
    SafariModal.Button(destination: URL(string: "https://github.com")!) {
        Text("Open Github")
    }
    .setupModalControl(SafariModal())
}
