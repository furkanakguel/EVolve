import SwiftUI

struct AppCoordinatorView: View {
    @StateObject private var viewModel = ComparisonViewModel()
    
    var body: some View {
        ZStack {
            AuroraBackgroundView()
            
            switch viewModel.currentScreen {
            case .selection:
                CarSelectionView()
                    .environmentObject(viewModel)
                    .transition(.asymmetric(
                        insertion: .move(edge: .leading).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))
            case .mileage:
                MileageInputView()
                    .environmentObject(viewModel)
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .leading).combined(with: .opacity)
                    ))
            case .loading:
                LoadingView()
                    .environmentObject(viewModel)
                    .transition(.asymmetric(
                        insertion: .opacity,
                        removal: .opacity
                    ))
            case .results:
                ResultsContainerView()
                    .environmentObject(viewModel)
                    .transition(.asymmetric(
                        insertion: .move(edge: .trailing).combined(with: .opacity),
                        removal: .move(edge: .trailing).combined(with: .opacity)
                    ))
            }
            
            if viewModel.currentScreen == .selection {
                VStack {
                    HStack {
                        Spacer()
                        Button {
                            viewModel.showSettings = true
                        } label: {
                            Image(systemName: "gearshape.fill")
                                .font(.system(size: 20))
                                .foregroundStyle(DS.textSecondary)
                                .frame(width: 44, height: 44)
                                .background(DS.surface)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(DS.surfaceBorder, lineWidth: 0.5))
                        }
                        .padding(.trailing, 24)
                        .padding(.top, 16)
                    }
                    Spacer()
                }
            }
        }
        .sheet(isPresented: $viewModel.showSettings) {
            SettingsView()
                .environmentObject(viewModel)
        }
        .preferredColorScheme(.dark)
    }
}


struct LoadingView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    
    @State private var carOffset: CGFloat = -150
    @State private var textIndex: Int = 0
    @State private var dotCount: Int = 0
    
    var loadingTexts: [String] {
        [
            viewModel.t(.loadingText1),
            viewModel.t(.loadingText2),
            viewModel.t(.loadingText3),
            viewModel.t(.loadingText4),
            viewModel.t(.loadingText5)
        ]
    }
    
    var body: some View {
        VStack(spacing: 60) {
            Spacer()
            
            ZStack {
                Rectangle()
                    .fill(
                        LinearGradient(colors: [.clear, DS.accent.opacity(0.8), .clear], startPoint: .leading, endPoint: .trailing)
                    )
                    .frame(height: 2)
                    .shadow(color: DS.accent, radius: 5, x: 0, y: 0)
                    .offset(y: 18)
                
                Image(systemName: "car.side.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 50, height: 25)
                    .foregroundColor(.white)
                    .shadow(color: .white.opacity(0.5), radius: 10, x: 0, y: 0)
                    .offset(x: carOffset)
                    .onAppear {
                        withAnimation(.linear(duration: 1.8).repeatForever(autoreverses: false)) {
                            carOffset = 150
                        }
                    }
            }
            .frame(width: 250)
            
            Text("\(loadingTexts[textIndex])\(String(repeating: ".", count: dotCount))")
                .font(.system(size: 18, weight: .medium, design: .rounded))
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .frame(width: 300, alignment: .center)
                .id(textIndex)
                .transition(.opacity)
                .onAppear {
                    Timer.scheduledTimer(withTimeInterval: 2.2, repeats: true) { _ in
                        withAnimation(.easeInOut(duration: 0.5)) {
                            textIndex = (textIndex + 1) % loadingTexts.count
                        }
                    }
                    Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in
                        dotCount = (dotCount + 1) % 4
                    }
                }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.clear)
    }
}
