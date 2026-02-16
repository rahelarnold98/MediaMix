//
//  SettingsView.swift
//  MediaMix
//
//  Created by Rahel Arnold
//
import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var appSettings: AppSettings
    @EnvironmentObject private var configManager: ConfigurationManager

    @StateObject private var dres = DresService.shared
    @StateObject private var vm = SettingsViewModel()

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            Form {
                RetrievalEngineSection(vm: vm)
                CollectionSection(vm: vm)
                ResultViewSection(vm: vm)
                DresSection(vm: vm, dres: dres)
                LogsSection()
            }
            .navigationTitle("Settings")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
            .onAppear {
                vm.onAppear(appSettings: appSettings, configManager: configManager)
            }
        }
        .frame(minWidth: 400, minHeight: 40)
    }
}
