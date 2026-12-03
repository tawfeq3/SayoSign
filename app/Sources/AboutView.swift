import SwiftUI

// MARK: - About (حول) — تفتح عند الضغط على بطاقة PlusStore في الإعدادات

struct AboutView: View {
    let version: String
    @Environment(\.dismiss) var dismiss

    private let whatsApp = URL(string: "https://wa.me/966539329163")!
    private let telegram = URL(string: "https://t.me/abdulmajeedG")!

    var body: some View {
        NavigationView {
            ZStack {
                SayoBackground()
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {
                        header
                        aboutCard
                        designCard
                        footer
                    }
                    .padding(.horizontal, Theme.Space.screen)
                    .padding(.top, 8)
                    .padding(.bottom, 30)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إغلاق") { dismiss() }
                }
            }
        }
        .navigationViewStyle(.stack)
    }

    // الشعار + الاسم
    private var header: some View {
        VStack(spacing: 10) {
            BrandMark(size: 92)
                .shadow(color: Theme.rose.opacity(0.25), radius: 16, y: 8)
            Text("PlusStore")
                .font(.system(size: 34, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.gradient)
            Text("متجر برامج تغيير الموقع")
                .font(SayoType.subheadline)
                .foregroundColor(Theme.textSecondary)
            Text("v" + version)
                .font(SayoType.micro)
                .foregroundColor(Theme.textTertiary)
        }
        .frame(maxWidth: .infinity)
        .padding(.top, 10)
    }

    // حول + واتساب
    private var aboutCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("حول")
                .font(.system(.headline, design: .rounded).weight(.bold))
                .foregroundColor(Theme.textPrimary)

            Text("متجر PlusStore لبرامج تغيير الموقع للآيفون")
                .font(SayoType.bodyStrong)
                .foregroundColor(Theme.textPrimary)
                .fixedSize(horizontal: false, vertical: true)

            Text("كل ما تحتاجه لتغيير موقعك في مكان واحد: تثبيت سهل وسريع، توقيع مباشر على جهازك، وتحديثات مستمرة لأفضل البرامج.")
                .font(SayoType.callout)
                .foregroundColor(Theme.textSecondary)
                .lineSpacing(3)
                .fixedSize(horizontal: false, vertical: true)

            DividerSoft()

            Link(destination: whatsApp) {
                HStack(spacing: 12) {
                    IconBadge(symbol: "message.fill", tint: Theme.success, size: 36)
                    VStack(alignment: .leading, spacing: 2) {
                        Text("واتساب")
                            .font(SayoType.bodyStrong)
                            .foregroundColor(Theme.textPrimary)
                        Text("للاستفسارات")
                            .font(SayoType.micro)
                            .foregroundColor(Theme.textTertiary)
                    }
                    Spacer()
                    Image(systemName: "arrow.up.right")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(Theme.textTertiary)
                        .flipsForRightToLeftLayoutDirection(true)
                }
                .contentShape(Rectangle())
            }
            .buttonStyle(PressableStyle())
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(card)
    }

    // قائمة التوقيع (التصميم والتجربة)
    private var designCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 7) {
                Image(systemName: "sparkles")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(Theme.coral)
                Text("التصميم والتجربة")
                    .font(.system(.footnote, design: .rounded).weight(.bold))
                    .foregroundColor(Theme.coral)
                Spacer()
            }

            HStack(spacing: 14) {
                ZStack(alignment: .bottomLeading) {
                    Circle()
                        .fill(Theme.inkGradient)
                        .frame(width: 58, height: 58)
                    Text("A")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .frame(width: 58, height: 58)
                    Image(systemName: "heart.fill")
                        .font(.system(size: 9, weight: .bold))
                        .foregroundColor(.white)
                        .frame(width: 20, height: 20)
                        .background(Circle().fill(Theme.coral))
                        .overlay(Circle().stroke(Theme.surface, lineWidth: 1.5))
                }
                VStack(alignment: .leading, spacing: 2) {
                    Text("صُمّم بحب بواسطة")
                        .font(SayoType.micro)
                        .foregroundColor(Theme.textTertiary)
                    Text("@abdulmajeedG")
                        .font(.system(.title3, design: .rounded).weight(.bold))
                        .foregroundColor(Theme.textPrimary)
                    Text("مصمم تيليجرام")
                        .font(SayoType.micro)
                        .foregroundColor(Theme.coral)
                }
                Spacer()
            }

            Link(destination: telegram) {
                HStack(spacing: 8) {
                    Image(systemName: "paperplane.fill")
                    Text("t.me/abdulmajeedG")
                        .environment(\.layoutDirection, .leftToRight)
                }
                .font(.system(.subheadline, design: .rounded).weight(.semibold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Radius.md, style: .continuous)
                        .fill(Theme.inkGradient)
                )
            }
            .buttonStyle(PressableStyle())
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                .fill(Theme.surface)
                .overlay(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                    .stroke(Theme.coral.opacity(0.28), lineWidth: 0.9))
        )
    }

    private var footer: some View {
        VStack(spacing: 6) {
            Text("وقّع. ثبّت. ابتكر.")
                .font(SayoType.caption)
                .foregroundColor(Theme.textTertiary)
            Text("PlusStore " + version)
                .font(SayoType.micro)
                .foregroundColor(Theme.textTertiary)
            // إشعار الرخصة (مطلوب بموجب GPL-3.0 و CC-BY 4.0)
            Text("مبني على SayoSign من murk · GPL-3.0 · الأيقونات: Twemoji (CC-BY 4.0)")
                .font(.system(size: 9.5, weight: .medium, design: .rounded))
                .foregroundColor(Theme.textTertiary.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.top, 2)
        }
        .padding(.top, 6)
        .frame(maxWidth: .infinity)
    }

    private var card: some View {
        RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
            .fill(Theme.surface)
            .overlay(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                .stroke(Theme.border, lineWidth: 0.7))
    }
}

// MARK: - الشروط (قائمة منبثقة بنفس شكل حول)

struct TermsView: View {
    @Environment(\.dismiss) var dismiss

    private let terms: [String] = [
        "التطبيق مخصص للاستخدام الشخصي، ويُستخدم مع شهاداتك الخاصة وأجهزتك الخاصة فقط.",
        "يتحمل المستخدم كامل المسؤولية عن البرامج التي يثبتها ويوقّعها عبر التطبيق.",
        "يُمنع استخدام التطبيق لتوزيع برامج مقرصنة أو لأي غرض مخالف للأنظمة.",
        "PlusStore غير تابع لشركة Apple ولا مرتبط بها.",
        "قد تتغير الخدمات والميزات أو تتوقف في أي وقت دون إشعار مسبق.",
        "باستخدامك للتطبيق فأنت توافق على هذه الشروط."
    ]

    var body: some View {
        NavigationView {
            ZStack {
                SayoBackground()
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        HStack(spacing: 12) {
                            IconBadge(symbol: "doc.text.fill", tint: Theme.coral, size: 46)
                            Text("الشروط")
                                .font(SayoType.title)
                                .foregroundColor(Theme.textPrimary)
                            Spacer()
                        }

                        VStack(alignment: .leading, spacing: 14) {
                            ForEach(terms.indices, id: \.self) { i in
                                HStack(alignment: .top, spacing: 10) {
                                    Text("\(i + 1)")
                                        .font(.system(size: 12, weight: .bold, design: .rounded))
                                        .foregroundColor(.white)
                                        .frame(width: 24, height: 24)
                                        .background(Circle().fill(Theme.inkGradient))
                                    Text(terms[i])
                                        .font(SayoType.callout)
                                        .foregroundColor(Theme.textSecondary)
                                        .lineSpacing(3)
                                        .fixedSize(horizontal: false, vertical: true)
                                }
                                if i < terms.count - 1 { DividerSoft() }
                            }
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(
                            RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                                .fill(Theme.surface)
                                .overlay(RoundedRectangle(cornerRadius: Theme.Radius.card, style: .continuous)
                                    .stroke(Theme.border, lineWidth: 0.7))
                        )
                    }
                    .padding(.horizontal, Theme.Space.screen)
                    .padding(.top, 8)
                    .padding(.bottom, 30)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إغلاق") { dismiss() }
                }
            }
        }
        .navigationViewStyle(.stack)
    }
}
