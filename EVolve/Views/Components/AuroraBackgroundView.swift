import SwiftUI


struct AuroraBackgroundView: View {
    
    @State private var moveA = false
    @State private var moveB = false
    
    var body: some View {
        ZStack {
            Color(red: 0.05, green: 0.05, blue: 0.06)
                .ignoresSafeArea()
            
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color.white.opacity(0.06),
                            .clear
                        ],
                        center: .center,
                        startRadius: 20,
                        endRadius: 300
                    )
                )
                .frame(width: 400, height: 400)
                .offset(
                    x: moveA ? -50 : 80,
                    y: moveA ? -200 : -100
                )
                .blur(radius: 60)
            
            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            Color(red: 0.4, green: 0.5, blue: 0.6).opacity(0.05),
                            .clear
                        ],
                        center: .center,
                        startRadius: 10,
                        endRadius: 250
                    )
                )
                .frame(width: 350, height: 350)
                .offset(
                    x: moveB ? 100 : 0,
                    y: moveB ? 250 : 150
                )
                .blur(radius: 60)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 15).repeatForever(autoreverses: true)) {
                moveA.toggle()
            }
            withAnimation(.easeInOut(duration: 20).repeatForever(autoreverses: true).delay(2)) {
                moveB.toggle()
            }
        }
    }
}
