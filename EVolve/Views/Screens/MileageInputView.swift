import SwiftUI


struct MileageInputView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    @FocusState private var isInputFocused: Bool
    @State private var appear = false
    
    var body: some View {
        ZStack(alignment: .bottom) {
            AuroraBackgroundView()
            
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 32) {
                    navBar
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : -10)
                    
                    selectedCarsSummary
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 20)
                    
                    odometerInput
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 30)
                    
                    quickPresets
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 35)
                    
                    parametersButton
                        .opacity(appear ? 1 : 0)
                        .offset(y: appear ? 0 : 40)
                    
                    Spacer(minLength: 120)
                }
                .padding(.top, 16)
            }
            
            if viewModel.canProceedFromMileage {
                bottomCTA
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .sheet(isPresented: $viewModel.showParameterSheet) {
            ParameterEditSheet()
                .environmentObject(viewModel)
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
                .presentationBackground(Color(red: 0.04, green: 0.05, blue: 0.10))
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.8).delay(0.1)) {
                appear = true
            }
        }
        .onTapGesture {
            isInputFocused = false
        }
    }
    
    
    private var navBar: some View {
        HStack {
            Button {
                viewModel.goBack()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 15, weight: .semibold))
                    Text(viewModel.t(.back))
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                }
                .foregroundStyle(DS.textSecondary)
            }
            
            Spacer()
            
            Text(viewModel.t(.stepOf(2, 3)))
                .font(.system(size: 13, weight: .medium, design: .rounded))
                .foregroundStyle(DS.textTertiary)
        }
        .padding(.horizontal, 24)
    }
    
    
    private var selectedCarsSummary: some View {
        HStack(spacing: 16) {
            if let iceModel = viewModel.selectedICEModel, let iceVariant = viewModel.selectedICEVariant {
                miniCarCard(make: viewModel.selectedICEBrand?.name ?? "", model: iceModel.name, variant: iceVariant.engineLabel, label: viewModel.t(.current), isEv: false)
            }
            
            Image(systemName: "arrow.right")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(DS.textTertiary)
            
            if let evModel = viewModel.selectedEVModel, let evVariant = viewModel.selectedEVVariant {
                miniCarCard(make: viewModel.selectedEVBrand?.name ?? "", model: evModel.name, variant: evVariant.engineLabel, label: viewModel.t(.alternative), isEv: true)
            }
        }
        .padding(.horizontal, 24)
    }
    
    private func miniCarCard(make: String, model: String, variant: String, label: String, isEv: Bool) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: isEv ? "bolt.car.fill" : "fuelpump.fill")
                    .font(.system(size: 16))
                    .foregroundStyle(isEv ? DS.accent : DS.textSecondary)
                
                Spacer()
                
                Text(label)
                    .font(.system(size: 10, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textTertiary)
                    .textCase(.uppercase)
                    .tracking(1)
            }
            
            VStack(alignment: .leading, spacing: 2) {
                Text(make)
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(DS.textSecondary)
                
                Text(model)
                    .font(.system(size: 15, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textPrimary)
                    .lineLimit(1)
                
                Text(variant)
                    .font(.system(size: 11, weight: .medium, design: .rounded))
                    .foregroundStyle(DS.textTertiary)
                    .lineLimit(1)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .card(cornerRadius: DS.radiusM)
    }
    
    // state patlarsa burdan
    
    private var odometerInput: some View {
        VStack(spacing: 16) {
            Text(viewModel.t(.mileageTitle))
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundStyle(DS.textPrimary)
            
            Text(viewModel.t(.mileageSubtitle))
                .font(.system(size: 15, weight: .regular, design: .rounded))
                .foregroundStyle(DS.textSecondary)
            
            HStack(alignment: .lastTextBaseline, spacing: 8) {
                TextField(viewModel.t(.mileagePlaceholder), text: $viewModel.odometerReading)
                    .keyboardType(.numberPad)
                    .focused($isInputFocused)
                    .font(.system(size: 48, weight: .bold, design: .rounded))
                    .foregroundStyle(DS.textPrimary)
                    .multilineTextAlignment(.center)
                    .tint(DS.accent)
                
                Text(viewModel.t(.km))
                    .font(.system(size: 20, weight: .medium, design: .rounded))
                    .foregroundStyle(DS.textSecondary)
            }
            .padding(.vertical, 20)
            .padding(.horizontal, 24)
            .card(cornerRadius: DS.radiusL)
        }
        .padding(.horizontal, 24)
    }
    
    
    private var quickPresets: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(viewModel.t(.quickSelect))
                .font(.system(size: 12, weight: .semibold, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .textCase(.uppercase)
                .tracking(1)
                .padding(.horizontal, 24)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    ForEach(
                        [("10.000", "10000"), ("15.000", "15000"), ("20.000", "20000"),
                         ("25.000", "25000"), ("30.000", "30000")],
                        id: \.0
                    ) { label, value in
                        Button {
                            withAnimation(.spring(response: 0.3)) {
                                viewModel.odometerReading = value
                            }
                        } label: {
                            Text("\(label) \(viewModel.t(.km))")
                                .font(.system(size: 14, weight: .medium, design: .rounded))
                                .foregroundStyle(viewModel.odometerReading == value ? DS.textPrimary : DS.textSecondary)
                                .padding(.horizontal, 16)
                                .padding(.vertical, 10)
                                .background(
                                    Capsule()
                                        .fill(viewModel.odometerReading == value ? DS.accent.opacity(0.2) : DS.surface)
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(viewModel.odometerReading == value ? DS.accent : DS.surfaceBorder, lineWidth: 1)
                                )
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
        }
    }
    
    
    private var parametersButton: some View {
        Button {
            viewModel.showParameterSheet = true
        } label: {
            HStack(spacing: 16) {
                Image(systemName: "slider.horizontal.3")
                    .font(.system(size: 18))
                    .foregroundStyle(DS.textSecondary)
                    .frame(width: 44, height: 44)
                    .background(DS.surfaceRaised)
                    .clipShape(Circle())
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(viewModel.t(.customizeParams))
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(DS.textPrimary)
                    
                    Text(viewModel.t(.customizeParamsDesc))
                        .font(.system(size: 13, weight: .regular, design: .rounded))
                        .foregroundStyle(DS.textSecondary)
                        .lineLimit(1)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 13, weight: .semibold))
                    .foregroundStyle(DS.textTertiary)
            }
            .padding(16)
            .card(cornerRadius: DS.radiusM)
        }
        .padding(.horizontal, 24)
    }
    
    
    private var bottomCTA: some View {
        VStack(spacing: 0) {
            LinearGradient(
                colors: [.clear, Color(red: 0.04, green: 0.05, blue: 0.10).opacity(0.9)],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 40)
            
            Button {
                isInputFocused = false
                viewModel.proceedToResults()
            } label: {
                HStack(spacing: 10) {
                    Text(viewModel.t(.calculateButton))
                    Image(systemName: "sparkles")
                        .font(.system(size: 15, weight: .bold))
                }
            }
            .buttonStyle(PremiumButtonStyle())
            .padding(.horizontal, 24)
            .padding(.bottom, 34)
            .background(DS.background)
        }
    }
}
