import AppKit
import SwiftUI

@MainActor
final class AboutWindow {
    private var window: NSWindow?

    func show() {
        if window == nil {
            let window = NSPanel(
                contentRect: NSRect(x: 0, y: 0, width: 510, height: 300),
                styleMask: [.titled, .closable], backing: .buffered, defer: false
            )
            window.title = "About Voxley"
            window.isReleasedWhenClosed = false
            window.contentView = NSHostingView(rootView: VoxleyAbout())
            window.center()
            self.window = window
        }
        NSApp.activate()
        window?.makeKeyAndOrderFront(nil)
        window?.orderFrontRegardless()
    }
}

struct VoxleyAbout: View {
    private static let website = URL(string: "https://voxley.si/")!

    private var version: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
    }

    private var appIcon: NSImage {
        Bundle.main.url(forResource: "AppIcon", withExtension: "icns")
            .flatMap(NSImage.init(contentsOf:)) ?? NSApp.applicationIconImage
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 14) {
                    Image(nsImage: appIcon)
                        .resizable().scaledToFit().frame(width: 62, height: 62)
                        .accessibilityHidden(true)
                    VStack(alignment: .leading, spacing: 3) {
                        Text("Voxley").font(.largeTitle.weight(.semibold))
                        Text("Version \(version)")
                            .foregroundStyle(.secondary)
                    }
                }
                Text("Private dictation for Mac. Speak wherever you type, with transcription on your device.")
                    .fixedSize(horizontal: false, vertical: true)

                VStack(alignment: .leading, spacing: 8) {
                    Text("Follow Voxley").font(.headline)
                    followLink("Website", icon: "globe", destination: Self.website)
                }
            }
            .padding(24)
            .frame(maxWidth: 540, alignment: .leading)
            .frame(maxWidth: .infinity)
        }
        .background(.black)
        .tint(.voxleyAccent)
    }

    private func followLink(_ title: LocalizedStringKey, icon: String, destination: URL) -> some View {
        Link(destination: destination) {
            Label {
                Text(title)
                    .foregroundStyle(Color.voxleyAccent)
            } icon: {
                Image(systemName: icon)
                    .foregroundStyle(Color.voxleyAccent)
            }
            .font(.callout.weight(.medium))
            .padding(.horizontal, 12)
            .frame(minHeight: 34)
            .glassEffect(.regular.interactive(), in: Capsule())
            .contentShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}
