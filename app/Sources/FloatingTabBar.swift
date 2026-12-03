import SwiftUI

/// Floating Liquid Glass tab bar. Three tabs are shown (Library, Apps, Settings);
/// the Certificates tab still exists in the TabView (tag 1) but has no button here.
/// Touching the bar enlarges it and the touched item, and the selection "lens" slides
/// between tabs.
struct FloatingTabBar: View {
    @Binding var selection: Int
    @ObservedObject var updates = UpdateStore.shared
    @Environment(\.colorScheme) private var scheme
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Namespace private var namespace
    @State private var pressedIndex: Int? = nil

    private let tabSymbols = ["square.stack.3d.up.fill", "checkmark.seal.fill", "square.grid.2x2.fill", "gearshape.fill"]

    /// Tab tags shown in the bar. Tag 1 (Certificates) is hidden.
    private let visibleTabs = [0, 2, 3]

    var body: some View {
        HStack(spacing: 2) {
            ForEach(visibleTabs, id: \.self) { index in
                tabButton(index)
            }
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 7)
        .frame(maxWidth: 560)
        .liquidGlassCapsule(scheme: scheme)
        .scaleEffect(pressedIndex != nil && !reduceMotion ? 1.045 : 1)
        .animation(reduceMotion ? nil : .spring(response: 0.34, dampingFraction: 0.62), value: pressedIndex)
        .padding(.horizontal, 14)
        .padding(.bottom, 8)
    }

    private func tabButton(_ index: Int) -> some View {
        let selected = selection == index
        let pressed = pressedIndex == index
        return Button {
            guard selection != index else { return }
            Haptics.selection()
            withAnimation(reduceMotion ? nil : .spring(response: 0.42, dampingFraction: 0.72)) {
                selection = index
            }
        } label: {
            VStack(spacing: 3) {
                ZStack(alignment: .topTrailing) {
                    Image(systemName: tabSymbols[index])
                        .font(.system(size: 21, weight: .semibold))
                        .symbolRenderingMode(.hierarchical)
                        .foregroundColor(selected ? Theme.coral : Theme.textPrimary.opacity(0.78))
                        .frame(width: 32, height: 26)
                    if index == 3 && updates.hasUpdate {
                        Circle()
                            .fill(Theme.coral)
                            .frame(width: 7, height: 7)
                            .overlay(Circle().stroke(Color.white.opacity(0.6), lineWidth: 1))
                            .offset(x: 3, y: -1)
                    }
                }
                Text(tabTitle(index))
                    .font(.system(size: 10.5, weight: selected ? .semibold : .medium, design: .rounded))
                    .foregroundColor(selected ? Theme.coral : Theme.textPrimary.opacity(0.7))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .scaleEffect(pressed && !reduceMotion ? 1.14 : 1)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .contentShape(Rectangle())
            .background {
                if selected {
                    selectionLens
                        .scaleEffect(pressed && !reduceMotion ? 1.08 : 1)
                        .matchedGeometryEffect(id: "selectedTab", in: namespace)
                }
            }
        }
        .buttonStyle(TabPressStyle { isDown in
            if isDown {
                pressedIndex = index
            } else if pressedIndex == index {
                pressedIndex = nil
            }
        })
        .accessibilityLabel(tabTitle(index))
        .modifier(SelectedTabTrait(selected: selected))
        .accessibilityIdentifier("tab.\(index)")
    }

    /// The glass "lens" behind the selected item: a soft blue tint, a bright rim and a
    /// small highlight, like the system tab bar.
    private var selectionLens: some View {
        Capsule(style: .continuous)
            .fill(
                LinearGradient(colors: [Theme.coral.opacity(0.20),
                                        Theme.coral.opacity(0.10)],
                               startPoint: .topLeading, endPoint: .bottomTrailing)
            )
            .overlay(
                Capsule(style: .continuous)
                    .fill(
                        RadialGradient(colors: [Color.white.opacity(scheme == .dark ? 0.16 : 0.45), .clear],
                                       center: .topLeading, startRadius: 1, endRadius: 60)
                    )
            )
            .overlay(
                Capsule(style: .continuous)
                    .stroke(
                        LinearGradient(colors: [Color.white.opacity(scheme == .dark ? 0.40 : 0.85),
                                                Color.white.opacity(0.08)],
                                       startPoint: .topLeading, endPoint: .bottomTrailing),
                        lineWidth: 0.9
                    )
            )
            .shadow(color: Theme.coral.opacity(0.18), radius: 8, y: 3)
    }

    private func tabTitle(_ index: Int) -> String {
        switch index {
        case 0: return L("Library")
        case 1: return L("Certificates")
        case 2: return "التطبيقات"
        default: return L("Settings")
        }
    }
}

/// Reports whether the finger is down, without changing how the button looks.
private struct TabPressStyle: ButtonStyle {
    let onPress: (Bool) -> Void

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .onChange(of: configuration.isPressed) { pressed in
                onPress(pressed)
            }
    }
}

private struct SelectedTabTrait: ViewModifier {
    let selected: Bool

    @ViewBuilder
    func body(content: Content) -> some View {
        if selected {
            content.accessibilityAddTraits(.isSelected)
        } else {
            content
        }
    }
}

extension View {
    /// Light Liquid Glass capsule for the floating dock. On iOS 26 the system glass
    /// reacts to touch; older versions fall back to a translucent material.
    @ViewBuilder
    func liquidGlassCapsule(scheme: ColorScheme) -> some View {
        let rim = LinearGradient(
            colors: [Color.white.opacity(scheme == .dark ? 0.30 : 0.75),
                     Color.white.opacity(0.06)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            self
                .glassEffect(.regular.interactive(), in: Capsule(style: .continuous))
                .overlay(Capsule(style: .continuous).stroke(rim, lineWidth: 0.8).allowsHitTesting(false))
                .shadow(color: Color.black.opacity(scheme == .dark ? 0.34 : 0.14), radius: 18, y: 8)
        } else {
            self
                .background(Capsule(style: .continuous).fill(.ultraThinMaterial))
                .overlay(Capsule(style: .continuous).stroke(rim, lineWidth: 0.8).allowsHitTesting(false))
                .shadow(color: Color.black.opacity(scheme == .dark ? 0.34 : 0.14), radius: 18, y: 8)
        }
        #else
        self
            .background(Capsule(style: .continuous).fill(.ultraThinMaterial))
            .overlay(Capsule(style: .continuous).stroke(rim, lineWidth: 0.8).allowsHitTesting(false))
            .shadow(color: Color.black.opacity(scheme == .dark ? 0.34 : 0.14), radius: 18, y: 8)
        #endif
    }

    /// Smoked Liquid Glass surface (the previous dark style). Kept for any other screen
    /// that still uses it.
    @ViewBuilder
    func smokedGlassCapsule(scheme: ColorScheme) -> some View {
        let smoke = Color(red: 0.03, green: 0.07, blue: 0.14)
        let smokeOpacity = scheme == .dark ? 0.62 : 0.72
        let rim = LinearGradient(
            colors: [.white.opacity(0.30), Theme.lilac.opacity(0.34),
                     Theme.coral.opacity(0.16), .white.opacity(0.05)],
            startPoint: .topLeading, endPoint: .bottomTrailing
        )
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            self
                .glassEffect(.regular.tint(smoke.opacity(smokeOpacity)), in: Capsule(style: .continuous))
                .overlay(Capsule(style: .continuous).stroke(rim, lineWidth: 0.9).allowsHitTesting(false))
                .shadow(color: Color.black.opacity(0.32), radius: 22, y: 10)
                .shadow(color: Theme.lilac.opacity(0.10), radius: 18, y: 2)
        } else {
            self
                .background(Capsule(style: .continuous).fill(smoke.opacity(scheme == .dark ? 0.88 : 0.92)))
                .overlay(Capsule(style: .continuous).stroke(rim, lineWidth: 0.9).allowsHitTesting(false))
                .shadow(color: Color.black.opacity(0.28), radius: 20, y: 10)
        }
        #else
        self
            .background(Capsule(style: .continuous).fill(smoke.opacity(scheme == .dark ? 0.88 : 0.92)))
            .overlay(Capsule(style: .continuous).stroke(rim, lineWidth: 0.9).allowsHitTesting(false))
            .shadow(color: Color.black.opacity(0.28), radius: 20, y: 10)
        #endif
    }

    /// Hides the native tab bar while retaining TabView's navigation state.
    @ViewBuilder func hideSystemTabBar() -> some View {
        if #available(iOS 16.0, *) {
            self.toolbar(.hidden, for: .tabBar)
        } else {
            self
        }
    }

    /// Reserves the space occupied by the floating capsule so the last row in
    /// every scroll view can still be reached above it.
    func floatingTabBarInset() -> some View {
        safeAreaInset(edge: .bottom, spacing: 0) {
            Color.clear
                .frame(height: 74)
                .accessibilityHidden(true)
        }
    }
}

/// On iOS 26 the dock is the system UITabBar, so the touch-following Liquid Glass
/// lens comes from iOS itself. Older versions keep the custom capsule.
struct DockBar: View {
    @Binding var selection: Int

    @ViewBuilder
    var body: some View {
        #if compiler(>=6.2)
        if #available(iOS 26.0, *) {
            SystemDockBar(selection: $selection)
                .frame(height: 62)
                .frame(maxWidth: 560)
                .padding(.bottom, 4)
        } else {
            FloatingTabBar(selection: $selection)
        }
        #else
        FloatingTabBar(selection: $selection)
        #endif
    }
}

private struct SystemDockBar: UIViewRepresentable {
    @Binding var selection: Int

    func makeCoordinator() -> Coordinator { Coordinator(selection: $selection) }

    func makeUIView(context: Context) -> UITabBar {
        let bar = UITabBar()
        bar.delegate = context.coordinator
        let entries: [(tag: Int, title: String, symbol: String)] = [
            (0, L("Library"), "square.stack.3d.up.fill"),
            (2, "التطبيقات", "square.grid.2x2.fill"),
            (3, L("Settings"), "gearshape.fill")
        ]
        bar.items = entries.map { entry in
            let item = UITabBarItem(title: entry.title, image: UIImage(systemName: entry.symbol), tag: entry.tag)
            item.accessibilityIdentifier = "tab.\(entry.tag)"
            return item
        }
        return bar
    }

    func updateUIView(_ bar: UITabBar, context: Context) {
        context.coordinator.selection = $selection
        bar.tintColor = UIColor(Theme.coral)
        bar.semanticContentAttribute = LocalizationManager.shared.layoutDirection == .rightToLeft
            ? .forceRightToLeft : .forceLeftToRight
        // Certificates (tag 1) has no item, so nothing is highlighted there.
        bar.selectedItem = bar.items?.first { $0.tag == selection }
    }

    final class Coordinator: NSObject, UITabBarDelegate {
        var selection: Binding<Int>

        init(selection: Binding<Int>) { self.selection = selection }

        func tabBar(_ tabBar: UITabBar, didSelect item: UITabBarItem) {
            guard selection.wrappedValue != item.tag else { return }
            Haptics.selection()
            selection.wrappedValue = item.tag
        }
    }
}
