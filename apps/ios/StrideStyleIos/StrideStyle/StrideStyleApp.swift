//
//  StrideStyleApp.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 1/10/26.
//

import SwiftUI
import Firebase

@main
struct StrideStyleApp: App {
    @StateObject private var authVM = AuthViewModel()
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            if authVM.user == nil {
                LoginView()
                    .environmentObject(authVM)
            } else {
                OutfitListView()
                    .environmentObject(authVM)
            }
        }
    }
}
