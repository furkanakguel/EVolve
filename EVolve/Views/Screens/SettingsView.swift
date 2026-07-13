import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var viewModel: ComparisonViewModel
    @ObservedObject var localization = Localization.shared
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            ZStack {
                AuroraBackgroundView()
                
                ScrollView {
                    VStack(spacing: 24) {
                        languageSection
                        aboutSection
                    }
                    .padding(24)
                }
            }
            .navigationTitle(viewModel.t(.settings))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(viewModel.t(.paramsDone)) {
                        dismiss()
                    }
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(DS.accent)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
    
    // state patlarsa burdan
    
    private var languageSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(viewModel.t(.language))
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(DS.textSecondary)
                .textCase(.uppercase)
                .tracking(1)
            
            VStack(spacing: 0) {
                ForEach(AppLanguage.allCases) { lang in
                    Button {
                        withAnimation {
                            localization.current = lang
                        }
                    } label: {
                        HStack {
                            Text(lang.flag)
                                .font(.system(size: 24))
                            
                            Text(lang.displayName)
                                .font(.system(size: 16, weight: .medium))
                                .foregroundStyle(DS.textPrimary)
                            
                            Spacer()
                            
                            if localization.current == lang {
                                Image(systemName: "checkmark")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundStyle(DS.accent)
                            }
                        }
                        .padding()
                        .background(DS.surface)
                    }
                    
                    if lang != AppLanguage.allCases.last {
                        Divider()
                            .background(DS.surfaceBorder)
                            .padding(.leading, 56)
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: DS.radiusM))
            .overlay(
                RoundedRectangle(cornerRadius: DS.radiusM)
                    .stroke(DS.surfaceBorder, lineWidth: 0.5)
            )
        }
    }
    
    
    private var aboutSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(viewModel.t(.about))
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(DS.textSecondary)
                .textCase(.uppercase)
                .tracking(1)
            
            VStack(spacing: 16) {
                HStack(spacing: 16) {
                    Image(systemName: "leaf.fill")
                        .font(.system(size: 32))
                        .foregroundStyle(DS.accent)
                        .frame(width: 60, height: 60)
                        .background(DS.surfaceRaised)
                        .clipShape(RoundedRectangle(cornerRadius: DS.radiusM))
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text("EVolve")
                            .font(.system(size: 20, weight: .bold, design: .rounded))
                            .foregroundStyle(DS.textPrimary)
                        
                        Text(viewModel.t(.appTagline))
                            .font(.system(size: 14))
                            .foregroundStyle(DS.textSecondary)
                    }
                    
                    Spacer()
                }
                
                Divider()
                    .background(DS.surfaceBorder)
                
                HStack {
                    Text(viewModel.t(.version))
                        .font(.system(size: 15))
                        .foregroundStyle(DS.textSecondary)
                    Spacer()
                    Text("2.0.0")
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(DS.textPrimary)
                }
            }
            .padding()
            .card(cornerRadius: DS.radiusM)
        }
    }
}
