//
//  AppSettings.swift
//  MediaMix
//
//  Created by Rahel Arnold
//

import Combine
import Foundation

final class AppSettings: ObservableObject {
    @Published var selectedDatabase: String = "v3c"
    @Published var isLoggedInToDres: Bool = false
    @Published var resultViewMode: ResultViewMode = .grid
    @Published var retrievalEngine: RetrievalEngine = .ferelight
    @Published var lheSelectedCategoryKeys: Set<String> = []
}
