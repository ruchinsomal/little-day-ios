import SwiftUI
import Combine

struct HomeView: View {
    @StateObject private var store = ScreenStore()
    private var language: String { store.language }
    private var selectedTab: Int { store.selectedTab }

    private let languages = [("en", "English", "🇺🇸"), ("es", "Español", "🇪🇸"), ("fr", "Français", "🇫🇷")]

    var body: some View {
        ZStack {
            Color.canvas.ignoresSafeArea()
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    welcomeCard
                    languagePicker
                    quickActions
                    tipCard
                }
                .padding(.horizontal, 22)
                .padding(.top, 14)
                .padding(.bottom, 32)
            }
        }
        .safeAreaInset(edge: .bottom) { tabBar }
        .preferredColorScheme(.light)
        .environment(\.locale, Locale(identifier: language))
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 3) {
                Text("app_name").font(.system(size: 17, weight: .bold, design: .rounded)).foregroundStyle(Color.ink)
                Text("tagline").font(.system(size: 12, weight: .medium)).foregroundStyle(Color.muted)
            }
            Spacer()
            ZStack {
                Circle().fill(Color.lilac).frame(width: 44, height: 44)
                Text("🌼").font(.system(size: 22))
            }
        }
    }

    private var welcomeCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Label("daily_moment", systemImage: "sparkles")
                    .font(.system(size: 12, weight: .semibold)).foregroundStyle(.white.opacity(0.83))
                Spacer()
                Image(systemName: "sun.max.fill").foregroundStyle(Color.yellow).font(.system(size: 20))
            }
            VStack(alignment: .leading, spacing: 6) {
                Text("welcome_title").font(.system(size: 29, weight: .bold, design: .rounded)).foregroundStyle(.white)
                Text("welcome_subtitle").font(.system(size: 14)).foregroundStyle(.white.opacity(0.84))
            }
            HStack(spacing: 7) {
                Image(systemName: "leaf.fill")
                Text("streak_label")
            }
            .font(.system(size: 12, weight: .semibold)).foregroundStyle(.white)
            .padding(.horizontal, 12).padding(.vertical, 8)
            .background(.white.opacity(0.18), in: Capsule())
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(LinearGradient(colors: [Color.plum, Color.berry], startPoint: .topLeading, endPoint: .bottomTrailing), in: RoundedRectangle(cornerRadius: 26))
        .overlay(alignment: .bottomTrailing) {
            Circle().stroke(.white.opacity(0.08), lineWidth: 28).frame(width: 110).offset(x: 28, y: 30).clipped()
        }
        .clipShape(RoundedRectangle(cornerRadius: 26))
    }

    private var languagePicker: some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionHeading("language_title", subtitle: "language_subtitle")
            HStack(spacing: 9) {
                ForEach(languages, id: \.0) { code, name, flag in
                    Button { withAnimation(.spring(response: 0.28)) { store.chooseLanguage(code) } } label: {
                        VStack(spacing: 8) {
                            Text(flag).font(.system(size: 23))
                            Text(name).font(.system(size: 11, weight: .semibold)).lineLimit(1).minimumScaleFactor(0.8)
                        }
                        .foregroundStyle(language == code ? Color.plum : Color.ink)
                        .frame(maxWidth: .infinity).frame(height: 72)
                        .background(language == code ? Color.lilac : .white, in: RoundedRectangle(cornerRadius: 17))
                        .overlay(RoundedRectangle(cornerRadius: 17).stroke(language == code ? Color.plum.opacity(0.45) : Color.line, lineWidth: 1))
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(name)
                    .accessibilityAddTraits(language == code ? .isSelected : [])
                }
            }
        }
    }

    private var quickActions: some View {
        VStack(alignment: .leading, spacing: 13) {
            sectionHeading("explore_title", subtitle: "explore_subtitle")
            HStack(spacing: 12) {
                actionCard(icon: "book.closed.fill", title: "action_journal", detail: "action_journal_detail", tint: Color.peach, symbol: "✍️")
                actionCard(icon: "heart.fill", title: "action_mood", detail: "action_mood_detail", tint: Color.mint, symbol: "💛")
            }
        }
    }

    private func actionCard(icon: String, title: LocalizedStringKey, detail: LocalizedStringKey, tint: Color, symbol: String) -> some View {
        Button {} label: {
            VStack(alignment: .leading, spacing: 12) {
                Text(symbol).font(.system(size: 21)).frame(width: 41, height: 41).background(tint, in: RoundedRectangle(cornerRadius: 13))
                VStack(alignment: .leading, spacing: 4) {
                    Text(title).font(.system(size: 14, weight: .bold, design: .rounded)).foregroundStyle(Color.ink)
                    Text(detail).font(.system(size: 11)).foregroundStyle(Color.muted).lineLimit(2)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 114, alignment: .leading).padding(14)
            .background(.white, in: RoundedRectangle(cornerRadius: 19))
            .overlay(RoundedRectangle(cornerRadius: 19).stroke(Color.line, lineWidth: 1))
        }.buttonStyle(.plain)
    }

    private var tipCard: some View {
        HStack(alignment: .top, spacing: 12) {
            Text("💡").font(.system(size: 21))
            VStack(alignment: .leading, spacing: 4) {
                Text("tip_title").font(.system(size: 13, weight: .bold, design: .rounded)).foregroundStyle(Color.ink)
                Text("tip_body").font(.system(size: 12)).foregroundStyle(Color.muted).fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(15).frame(maxWidth: .infinity, alignment: .leading)
        .background(Color.butter, in: RoundedRectangle(cornerRadius: 17))
    }

    private func sectionHeading(_ title: LocalizedStringKey, subtitle: LocalizedStringKey) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title).font(.system(size: 18, weight: .bold, design: .rounded)).foregroundStyle(Color.ink)
            Text(subtitle).font(.system(size: 12)).foregroundStyle(Color.muted)
        }
    }

    private var tabBar: some View {
        HStack {
            tab(icon: "house.fill", title: "tab_home", index: 0)
            tab(icon: "square.grid.2x2.fill", title: "tab_discover", index: 1)
            tab(icon: "person.fill", title: "tab_profile", index: 2)
        }
        .padding(.top, 12).padding(.bottom, 8).background(.white.shadow(.drop(color: .black.opacity(0.06), radius: 10, y: -3)))
    }

    private func tab(icon: String, title: LocalizedStringKey, index: Int) -> some View {
        Button { store.selectedTab = index } label: {
            VStack(spacing: 5) {
                Image(systemName: icon).font(.system(size: 17, weight: .semibold))
                Text(title).font(.system(size: 10, weight: .semibold))
            }
            .foregroundStyle(selectedTab == index ? Color.plum : Color.muted)
            .frame(maxWidth: .infinity)
        }.buttonStyle(.plain)
    }
}

private extension Color {
    static let canvas = Color(red: 0.975, green: 0.965, blue: 0.95)
    static let ink = Color(red: 0.20, green: 0.17, blue: 0.23)
    static let muted = Color(red: 0.52, green: 0.49, blue: 0.54)
    static let plum = Color(red: 0.39, green: 0.25, blue: 0.48)
    static let berry = Color(red: 0.64, green: 0.37, blue: 0.53)
    static let lilac = Color(red: 0.93, green: 0.89, blue: 0.95)
    static let peach = Color(red: 1.0, green: 0.91, blue: 0.84)
    static let mint = Color(red: 0.86, green: 0.94, blue: 0.87)
    static let butter = Color(red: 1.0, green: 0.96, blue: 0.84)
    static let line = Color(red: 0.91, green: 0.89, blue: 0.90)
}

@MainActor
private final class ScreenStore: ObservableObject {
    @Published var language = UserDefaults.standard.string(forKey: "preferredLanguage") ?? "en"
    @Published var selectedTab = 0

    func chooseLanguage(_ code: String) {
        language = code
        UserDefaults.standard.set(code, forKey: "preferredLanguage")
    }
}
