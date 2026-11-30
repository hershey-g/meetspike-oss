import MeetspikeHRCore
import SwiftUI
import UIKit

/// Shown wherever the app has no Meetspike server yet (Menu, Today, Dates): says the app needs the person's own
/// server, hands over a prompt for their AI agent to set it up, and links to pairing for people who have one.
/// Replaces the red "Add your Meetspike URL" errors a fresh install used to show.
struct ServerSetupCard: View {
    /// "Scan setup code": opens Phone settings, where the scanner is the first button.
    var haveServer: () -> Void
    /// Draw its own card background. Off inside a List section, which already has one.
    var framed = true

    @State private var copied = false
    @State private var showPrompt = false

    var body: some View {
        let content = VStack(alignment: .leading, spacing: 14) {
            Image(systemName: "server.rack")
                .font(.title2)
                .foregroundStyle(Theme.accent)
                .accessibilityHidden(true)
            Text(ServerSetupGuide.title).font(.title3.weight(.semibold))
            Text(ServerSetupGuide.message).font(.subheadline).foregroundStyle(.secondary)

            Text(ServerSetupGuide.aiLine).font(.subheadline)

            Button(action: copy) {
                Label(copied ? "Copied" : "Copy setup prompt", systemImage: copied ? "checkmark" : "doc.on.doc")
                    .font(.body.weight(.semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .tint(Theme.buttonFill)
            .controlSize(.large)
            .accessibilityHint("Copies instructions for your AI agent")

            ShareLink(item: ServerSetupGuide.prompt, subject: Text("Meetspike setup prompt")) {
                Label("Send it to my computer", systemImage: "square.and.arrow.up")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)

            DisclosureGroup(isExpanded: $showPrompt) {
                Text(ServerSetupGuide.prompt)
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)
                    .textSelection(.enabled)
                    .padding(.top, 6)
            } label: {
                Text("See the prompt").font(.footnote)
            }

            Divider().padding(.vertical, 2)

            Text(ServerSetupGuide.haveServerLine).font(.footnote).foregroundStyle(.secondary)
            HStack(spacing: 16) {
                Button(action: haveServer) {
                    Label("Scan setup code", systemImage: "qrcode.viewfinder").font(.subheadline.weight(.semibold))
                }
                // Borderless: inside a List row a plain button turns the whole row into its tap target.
                .buttonStyle(.borderless)
                Spacer()
                if let url = URL(string: ServerSetupGuide.repoURL) {
                    Link(destination: url) {
                        Label("Guide", systemImage: "arrow.up.right").font(.subheadline)
                    }
                    .buttonStyle(.borderless)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)

        if framed {
            content
                .padding(20)
                .background(Theme.card, in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        } else {
            content.padding(.vertical, 8)
        }
    }

    private func copy() {
        UIPasteboard.general.string = ServerSetupGuide.prompt
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        copied = true
        Task {
            try? await Task.sleep(for: .seconds(2))
            copied = false
        }
    }
}

