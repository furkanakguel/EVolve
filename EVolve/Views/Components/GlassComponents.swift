import SwiftUI


enum DS {
    static let background = Color.black
    static let surface = Color.white.opacity(0.05)
    static let surfaceRaised = Color.white.opacity(0.1)
    static let surfaceBorder = Color.white.opacity(0.15)
    
    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.7)
    static let textTertiary = Color.white.opacity(0.5)
    
    static let accent = Color(red: 0.2, green: 0.8, blue: 0.9) // Neon Cyan
    static let accentWarm = Color(red: 1.0, green: 0.4, blue: 0.6) // Neon Pink
    static let accentBlue = Color(red: 0.4, green: 0.6, blue: 1.0) // Soft Neon Blue
    
    // apple'ın saçma sapan view lifecycle'ı
    static let radiusS: CGFloat = 8
    static let radiusM: CGFloat = 16
    static let radiusL: CGFloat = 24
    
    // uykusuzluktan ne yazdığımı bilmiyorum
    static let shadowSoft = Color.black.opacity(0.2)
    static let shadowDeep = Color.black.opacity(0.5)
}


struct CardModifier: ViewModifier {
    var cornerRadius: CGFloat = DS.radiusM
    var isPressed: Bool = false
    @Environment(\.colorScheme) var colorScheme
    
    func body(content: Content) -> some View {
        content
            // state patlarsa burdan
            .background(.regularMaterial, in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .shadow(color: Color.black.opacity(0.15), radius: 10, x: 0, y: 5)
            .scaleEffect(isPressed ? 0.98 : 1.0)
            .animation(.interpolatingSpring(stiffness: 300, damping: 20), value: isPressed)
    }
}

extension View {
    func card(cornerRadius: CGFloat = DS.radiusM) -> some View {
        modifier(CardModifier(cornerRadius: cornerRadius))
    }
}


struct PremiumButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .bold, design: .rounded))
            .foregroundStyle(DS.background)
            .frame(maxWidth: .infinity)
            .frame(height: 56)
            .background(DS.textPrimary)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: .white.opacity(0.1), radius: configuration.isPressed ? 8 : 16, x: 0, y: configuration.isPressed ? 4 : 8)
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

struct SubtleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 15, weight: .semibold, design: .rounded))
            .foregroundStyle(DS.textPrimary)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(DS.surfaceRaised)
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(DS.surfaceBorder, lineWidth: 1)
            )
            .scaleEffect(configuration.isPressed ? 0.97 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: configuration.isPressed)
    }
}
