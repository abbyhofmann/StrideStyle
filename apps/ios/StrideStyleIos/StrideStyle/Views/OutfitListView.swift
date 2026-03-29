import SwiftUI

struct OutfitListView: View {

    @EnvironmentObject var authVM: AuthViewModel
    @StateObject private var viewModel = OutfitListViewModel()

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.errorMessage {
                    Text(error)
                } else {
                    // todo - update content displayed here 
                    List(viewModel.outfits) { outfit in
                        VStack(alignment: .leading) {
                            Text("Activity: \(outfit.activity?.type.rawValue ?? "Unknown")")

                            if let distance = outfit.activity?.distanceMiles {
                                Text("\(distance, specifier: "%.1f") miles")
                                    .font(.subheadline)
                            }
                        }
                    }
                }
            }
            .navigationTitle("My Outfits")
            .toolbar {
                Button("Logout") {
                    authVM.signOut()
                }
            }
        }
        .task {
            await viewModel.loadOutfits()
        }
    }
}
