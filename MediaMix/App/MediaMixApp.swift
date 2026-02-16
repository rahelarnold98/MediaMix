//
//  MediaMixApp.swift
//  MediaMix
//
//  Created by Rahel Arnold
//

import SwiftUI

@main
struct MediaMixApp: App {
    @State private var appModel = AppModel()
    @StateObject private var resultsManager = ResultsManager()
    @StateObject private var appSettings = AppSettings()

    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace

    static var spaceHasBeenOpened: Bool = false

    @AppStorage("isQueryWindowOpen") private var isQueryWindowOpen: Bool = true
    @Environment(\.openWindow) private var openWindow
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup(id: "queryWindow") {
            QuerySystemView()
                .environmentObject(resultsManager)
                .environmentObject(appSettings)
                .environmentObject(ConfigurationManager.shared)
                .environment(appModel)
                .frame(width: 800, height: 1400)
                .onAppear {
                    Task {
                        await openImmersiveSpaceIfNeeded()
                    }
                }
        }
        .defaultSize(CGSize(width: 1000, height: 800))
        .onChange(of: scenePhase) { _, newPhase in
            guard newPhase == .active else { return }
            if !isQueryWindowOpen {
                openWindow(id: "queryWindow")
            }
        }

        // Second WindowGroup for SingleSegmentView
        WindowGroup("Segment Viewer", id: "segmentViewer") {
            if let segment = resultsManager.selectedSegment {
                SingleSegmentView(segment: segment)
                    .environmentObject(resultsManager)
                    .environmentObject(appSettings)

            } else {
                Text("No segment selected")
                    .frame(width: 400, height: 300)
            }
        }.defaultSize(CGSize(width: 1200, height: 1000))

        // Immersive space with 3D content
        ImmersiveSpace(id: appModel.immersiveSpaceID) {
            ResultsImmersiveView()
                .environmentObject(resultsManager)
                .environmentObject(appSettings)
//            resultsImmersiveView
        }
        .immersionStyle(selection: .constant(.mixed), in: .mixed)

        WindowGroup("Grid Results", id: "gridResults") {
            ResultsGridView()
                .environmentObject(resultsManager)
                .environmentObject(appSettings)
        }
        .defaultSize(CGSize(width: 1200, height: 800))

        // Submission Pop Up
        WindowGroup("Submission Status", id: "submissionStatus") {
            SubmissionStatusView()
                .environmentObject(SubmissionPopupModel.shared)
                .environmentObject(appSettings)
        }
        .defaultSize(CGSize(width: 420, height: 200))
        .windowResizability(.contentSize)
    }

    init() {
//        print("MediaMixApp initialized")
//        resultsImmersiveView.environmentObject(resultsManager)
    }

    /// Opens the immersive space if it's not already open
    private func openImmersiveSpaceIfNeeded() async {
        guard appModel.immersiveSpaceState != .open else { return }
        print("Opening immersive space")
        let result = await openImmersiveSpace(id: appModel.immersiveSpaceID)
        appModel.immersiveSpaceState = (result == .opened) ? .open : .closed
    }
}
