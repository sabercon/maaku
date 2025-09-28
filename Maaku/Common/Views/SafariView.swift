#if os(iOS)
    import SafariServices
    import SwiftUI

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

    @Observable class SafariViewModal: ModalControl {
        private var urlPresented: IdentifiableWrapper<URL>?

        func open(url: URL) {
            if url.isWebLink {
                urlPresented = IdentifiableWrapper(url)
            }
        }

        struct Button<Label: View>: View {
            let url: URL
            @ViewBuilder let label: Label

            @Environment(SafariViewModal.self) private var control

            var body: some View {
                SwiftUI.Button {
                    control.open(url: url)
                } label: {
                    label
                }
            }
        }

        var setup: some ViewModifier {
            Setup(control: self)
        }

        private struct Setup: ViewModifier {
            @Bindable var control: SafariViewModal

            func body(content: Content) -> some View {
                content.fullScreenCover(item: $control.urlPresented) {
                    SafariView(url: $0.id)
                }
            }
        }
    }

    #Preview {
        SafariViewModal.Button(url: URL(string: "https://github.com")!) {
            Text("Open Github")
        }
        .setupModalControl(SafariViewModal())
    }
#endif
