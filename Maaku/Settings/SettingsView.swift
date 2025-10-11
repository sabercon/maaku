import StoreKit
import SwiftUI

struct SettingsView: View {
    @Environment(\.requestReview) private var requestReview

    var body: some View {
        Form {
            review
            contact
            info
        }
        .navigationInlineTitle("Settings")
        .setupModalControl(SafariModal())
    }

    private var review: some View {
        Section {
            Button {
                requestReview()
            } label: {
                Label {
                    Text("Rate us on the App Store!")
                } icon: {
                    Image(systemName: "star.fill").foregroundStyle(.yellow)
                }

            }
        } header: {
            Text("Review")
        } footer: {
            Text(
                "If you find \(AppInfo.displayName) useful, please consider rating us on the App Store. It would help us a lot."
            )
        }

    }

    private var contact: some View {
        Section("Contact") {
            SafariModal.Button(destination: URL(string: "https://x.com/wenkaiyn")!) {
                LabeledContent("Twitter", value: "wenkaiyn")
                    .textSelection(.enabled)
            }

            Link(destination: URL(string: "mailto:wenkaiyn@gmail.com")!) {
                LabeledContent("Mail", value: "wenkaiyn@gmail.com")
                    .textSelection(.enabled)
            }
        }
    }

    private var info: some View {
        VStack {
            Text("Created by Wenkai Yuan")
            Text("Version \(AppInfo.version) (\(AppInfo.build))")
        }
        .listRowPlain()
        .foregroundStyle(.secondary)
        .frame(maxWidth: .infinity, alignment: .center)
    }
}

#Preview {
    NavigationStack {
        SettingsView()
    }
}
