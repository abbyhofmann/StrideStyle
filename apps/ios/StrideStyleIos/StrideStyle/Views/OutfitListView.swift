//
//  OutfitListView.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 1/10/26.
//


import SwiftUI

struct OutfitListView: View {
//    @State private var outfits: [Outfit] = []
//
//    var body: some View {
//        List(outfits) { outfit in
//            Text("\(outfit.top) + \(outfit.bottom)")
//        }
//        .onAppear {
//            APIClient.shared.apiRequest(path: "/outfits") { data in
//                guard let data = data else { return }
//                if let decoded = try? JSONDecoder().decode([Outfit].self, from: data) {
//                    DispatchQueue.main.async {
//                        self.outfits = decoded
//                    }
//                }
//            }
//        }
//    }
    @EnvironmentObject var authVM: AuthViewModel

        var body: some View {
            VStack(spacing: 20) {
                Text("Welcome!")
                    .font(.title)

                Button("Log Out") {
                    authVM.signOut()
                }
                .foregroundColor(.red)
            }
            .padding()
        }
}
