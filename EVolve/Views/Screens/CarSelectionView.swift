import SwiftUI


struct CarSelectionView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    @State private var appear = false

    
    var body: some View {
        VStack(spacing: 0) {
            // bi ara burayı refactor etmek lazım
            header
                .opacity(appear ? 1 : 0)
                .offset(y: appear ? 0 : -15)
                .padding(.top, 20)
                .padding(.bottom, 16)
            
            tabBar
                .padding(.horizontal, 24)
                .opacity(appear ? 1 : 0)
            
            TabView(selection: $viewModel.activeTab) {
                iceSelectionFlow
                    .tag(0)
                
                evSelectionFlow
                    .tag(1)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.interpolatingSpring(stiffness: 300, damping: 25), value: viewModel.activeTab)
            
            if viewModel.canProceedFromSelection {
                bottomAction
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.6)) {
                appear = true
            }
        }

    }
    
    
    private var header: some View {
        HStack(alignment: .top) {
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 8) {
                    Image(systemName: "leaf.fill")
                        .foregroundStyle(DS.accent)
                    Text("EVolve")
                        .font(.system(size: 13, weight: .bold, design: .rounded))
                        .foregroundStyle(DS.accent)
                        .textCase(.uppercase)
                        .tracking(2)
                }
                
                Text(viewModel.t(.selectionTitle))
                    .font(.system(size: 32, weight: .heavy, design: .rounded))
                    .foregroundStyle(DS.textPrimary)
                
                Text(viewModel.t(.selectionSubtitle))
                    .font(.system(size: 15, weight: .medium))
                    .foregroundStyle(DS.textSecondary)
            }

        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 24)
    }
    
    
    private var tabBar: some View {
        HStack(spacing: 0) {
            Button {
                viewModel.activeTab = 0
            } label: {
                VStack(spacing: 12) {
                    Text(viewModel.t(.yourCar))
                        .font(.system(size: 15, weight: viewModel.activeTab == 0 ? .bold : .semibold, design: .rounded))
                        .foregroundStyle(viewModel.activeTab == 0 ? DS.textPrimary : DS.textSecondary)
                    
                    Rectangle()
                        .fill(viewModel.activeTab == 0 ? DS.textPrimary : .clear)
                        .frame(height: 3)
                        .cornerRadius(1.5)
                }
            }
            .frame(maxWidth: .infinity)
            
            Button {
                viewModel.activeTab = 1
            } label: {
                VStack(spacing: 12) {
                    Text(viewModel.t(.evAlternative))
                        .font(.system(size: 15, weight: viewModel.activeTab == 1 ? .bold : .semibold, design: .rounded))
                        .foregroundStyle(viewModel.activeTab == 1 ? DS.accent : DS.textSecondary)
                    
                    Rectangle()
                        .fill(viewModel.activeTab == 1 ? DS.accent : .clear)
                        .frame(height: 3)
                        .cornerRadius(1.5)
                }
            }
            .frame(maxWidth: .infinity)
        }
        .background(
            VStack {
                Spacer()
                Rectangle().fill(DS.surfaceBorder).frame(height: 1)
            }
        )
    }
    
    // uykusuzluktan ne yazdığımı bilmiyorum
    
    private var iceSelectionFlow: some View {
        VStack(spacing: 0) {
            if viewModel.iceStep != .brand {
                breadcrumbs(
                    brand: viewModel.selectedICEBrand,
                    model: viewModel.selectedICEModel,
                    onBack: viewModel.iceGoBack
                )
            }
            
            ScrollView(.vertical, showsIndicators: false) {
                switch viewModel.iceStep {
                case .brand:
                    brandGrid(brands: viewModel.filteredICEBrands, searchText: $viewModel.iceSearchText, onSelect: viewModel.selectICEBrand)
                case .model:
                    if let brand = viewModel.selectedICEBrand {
                        modelCarousel(models: brand.models, onSelect: viewModel.selectICEModel)
                    }
                case .variant:
                    if let model = viewModel.selectedICEModel {
                        variantList(variants: model.variants, selectedVariant: viewModel.selectedICEVariant, onSelect: viewModel.selectICEVariant)
                    }
                }
            }
        }
    }
    
    
    private var evSelectionFlow: some View {
        VStack(spacing: 0) {
            if viewModel.evStep != .brand {
                breadcrumbs(
                    brand: viewModel.selectedEVBrand,
                    model: viewModel.selectedEVModel,
                    onBack: viewModel.evGoBack
                )
            }
            
            ScrollView(.vertical, showsIndicators: false) {
                switch viewModel.evStep {
                case .brand:
                    brandGrid(brands: viewModel.filteredEVBrands, searchText: $viewModel.evSearchText, onSelect: viewModel.selectEVBrand)
                case .model:
                    if let brand = viewModel.selectedEVBrand {
                        modelCarousel(models: brand.models, onSelect: viewModel.selectEVModel)
                    }
                case .variant:
                    if let model = viewModel.selectedEVModel {
                        variantList(variants: model.variants, selectedVariant: viewModel.selectedEVVariant, onSelect: viewModel.selectEVVariant)
                    }
                }
            }
        }
    }
    
    // TODO: buraya sonra dönerim
    
    private func breadcrumbs(brand: CarBrand?, model: CarModel?, onBack: @escaping () -> Void) -> some View {
        HStack(spacing: 12) {
            Button(action: onBack) {
                Image(systemName: "arrow.left")
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(DS.textPrimary)
                    .frame(width: 44, height: 44)
                    .background(DS.surfaceRaised)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(DS.surfaceBorder, lineWidth: 1))
            }
            
            HStack(spacing: 6) {
                if let b = brand {
                    Text(b.name)
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(model == nil ? DS.textPrimary : DS.textSecondary)
                }
                if let m = model {
                    Text("/")
                        .foregroundStyle(DS.textTertiary)
                    Text(m.name)
                        .font(.system(size: 15, weight: .bold, design: .rounded))
                        .foregroundStyle(DS.textPrimary)
                }
            }
            Spacer()
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
    }
    
    
    private func brandGrid(brands: [CarBrand], searchText: Binding<String>, onSelect: @escaping (CarBrand) -> Void) -> some View {
        VStack(spacing: 24) {
            HStack(spacing: 12) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(DS.textSecondary)
                    .font(.system(size: 18, weight: .semibold))
                TextField(viewModel.t(.searchPlaceholder), text: searchText)
                    .foregroundStyle(DS.textPrimary)
                    .autocorrectionDisabled()
            }
            .padding(16)
            .background(DS.surfaceRaised)
            .clipShape(RoundedRectangle(cornerRadius: DS.radiusM))
            .overlay(RoundedRectangle(cornerRadius: DS.radiusM).stroke(DS.surfaceBorder, lineWidth: 1))
            .padding(.horizontal, 24)
            .padding(.top, 16)
            
            let columns = [GridItem(.flexible()), GridItem(.flexible())]
            
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(brands) { brand in
                    Button {
                        onSelect(brand)
                    } label: {
                        VStack(spacing: 16) {
                            AsyncImage(url: URL(string: "https://www.google.com/s2/favicons?domain=\(brand.logoDomain)&sz=128")) { phase in
                                switch phase {
                                case .empty:
                                    ProgressView()
                                        .frame(width: 48, height: 48)
                                case .success(let image):
                                    image
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 48, height: 48)
                                        // firmaların orjinal renklerini bozmamak için dokunmuyoruz.
                                case .failure:
                                    Image(systemName: "car.circle.fill")
                                        .font(.system(size: 48))
                                        .foregroundStyle(DS.textSecondary)
                                @unknown default:
                                    EmptyView()
                                }
                            }
                            
                            VStack(spacing: 4) {
                                Text(brand.name)
                                    .font(.system(size: 16, weight: .bold, design: .rounded))
                                    .foregroundStyle(DS.textPrimary)
                                Text("\(brand.models.count) Model")
                                    .font(.system(size: 12, weight: .medium, design: .rounded))
                                    .foregroundStyle(DS.textSecondary)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 24)
                        .card()
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 120)
        }
    }
    
    
    private func modelCarousel(models: [CarModel], onSelect: @escaping (CarModel) -> Void) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(viewModel.t(.selectModel))
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .textCase(.uppercase)
                .tracking(1.5)
                .padding(.horizontal, 24)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(models) { model in
                        Button {
                            onSelect(model)
                        } label: {
                            VStack(alignment: .leading, spacing: 0) {
                                AsyncImage(url: URL(string: model.imageUrl)) { phase in
                                    switch phase {
                                    case .empty:
                                        ZStack {
                                            DS.surfaceRaised
                                            ProgressView()
                                        }
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .scaledToFill()
                                    case .failure:
                                        ZStack {
                                            DS.surfaceRaised
                                            Image(systemName: "car.side.fill")
                                                .font(.system(size: 40))
                                                .foregroundStyle(DS.textTertiary)
                                        }
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                .frame(height: 120)
                                .clipped()
                                
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(model.name)
                                        .font(.system(size: 18, weight: .bold, design: .rounded))
                                        .foregroundStyle(DS.textPrimary)
                                    
                                    Text(model.yearRange)
                                        .font(.system(size: 13, weight: .medium, design: .rounded))
                                        .foregroundStyle(DS.textSecondary)
                                }
                                .padding(16)
                            }
                            .frame(width: 240)
                            .card()
                        }
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 24) // for shadow
            }
        }
        .padding(.top, 16)
    }
    
    
    private func variantList(variants: [CarVariant], selectedVariant: CarVariant?, onSelect: @escaping (CarVariant) -> Void) -> some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(viewModel.t(.selectVariant))
                .font(.system(size: 14, weight: .bold, design: .rounded))
                .foregroundStyle(DS.textTertiary)
                .textCase(.uppercase)
                .tracking(1.5)
                .padding(.horizontal, 24)
            
            LazyVStack(spacing: 16) {
                ForEach(variants) { variant in
                    let isSelected = selectedVariant?.id == variant.id
                    
                    Button {
                        onSelect(variant)
                    } label: {
                        VStack(alignment: .leading, spacing: 16) {
                            HStack(alignment: .top) {
                                VStack(alignment: .leading, spacing: 6) {
                                    Text(variant.engineLabel)
                                        .font(.system(size: 20, weight: .heavy, design: .rounded))
                                        .foregroundStyle(isSelected ? DS.accent : DS.textPrimary)
                                    
                                    Text(variant.fullLabel)
                                        .font(.system(size: 14, weight: .medium, design: .rounded))
                                        .foregroundStyle(DS.textSecondary)
                                        .lineLimit(2)
                                        .multilineTextAlignment(.leading)
                                }
                                
                                Spacer()
                                
                                if isSelected {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 28))
                                        .foregroundStyle(DS.accent)
                                } else {
                                    Circle()
                                        .stroke(DS.surfaceBorder, lineWidth: 2)
                                        .frame(width: 28, height: 28)
                                }
                            }
                            
                            HStack(spacing: 16) {
                                specPill(icon: variant.fuelType.icon, text: variant.consumptionLabel)
                                specPill(icon: "bolt.car", text: "\(variant.horsepower) \(viewModel.t(.hp))")
                                specPill(icon: "timer", text: "\(String(format: "%.1f", variant.zeroToHundred))s")
                            }
                        }
                        .padding(20)
                        .background(isSelected ? DS.accent.opacity(0.05) : Color.clear)
                        .card()
                        .overlay(
                            RoundedRectangle(cornerRadius: DS.radiusM, style: .continuous)
                                .stroke(isSelected ? DS.accent : .clear, lineWidth: 2)
                        )
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 120)
        }
        .padding(.top, 16)
    }
    
    private func specPill(icon: String, text: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundStyle(DS.textTertiary)
            Text(text)
                .font(.system(size: 13, weight: .bold, design: .rounded))
                .foregroundStyle(DS.textSecondary)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(DS.surfaceRaised)
        .clipShape(Capsule())
    }
    
    
    private var bottomAction: some View {
        VStack(spacing: 0) {
            LinearGradient(
                colors: [.clear, DS.background],
                startPoint: .top,
                endPoint: .bottom
            )
            .frame(height: 40)
            
            VStack(spacing: 20) {
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(viewModel.t(.current))
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(DS.textTertiary)
                            .textCase(.uppercase)
                        Text(viewModel.iceSelectionSummary ?? "")
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                            .foregroundStyle(DS.textPrimary)
                            .lineLimit(1)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Image(systemName: "arrow.right")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(DS.textTertiary)
                    
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(viewModel.t(.alternative))
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .foregroundStyle(DS.accent)
                            .textCase(.uppercase)
                        Text(viewModel.evSelectionSummary ?? "")
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                            .foregroundStyle(DS.textPrimary)
                            .lineLimit(1)
                    }
                    .frame(maxWidth: .infinity, alignment: .trailing)
                }
                .padding(.horizontal, 8)
                
                Button {
                    viewModel.proceedToMileage()
                } label: {
                    Text(viewModel.t(.continueButton))
                }
                .buttonStyle(PremiumButtonStyle())
                .disabled(!viewModel.canProceedToMileage)
                .opacity(viewModel.canProceedToMileage ? 1.0 : 0.4)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 34)
            .background(DS.background)
        }
    }


}
