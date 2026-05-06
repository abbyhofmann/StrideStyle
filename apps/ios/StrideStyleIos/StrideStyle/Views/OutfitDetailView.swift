//
//  OutfitDetailView.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 5/3/26.
//


import SwiftUI

struct OutfitDetailView: View {
    let outfit: Outfit

    var body: some View {
        VStack(spacing: 20) {

            Text("Outfit Details")
                .font(.title)

            Text("Activity: \(outfit.activity?.type.rawValue ?? "Unknown")")

            if let distance = outfit.activity?.distanceMiles {
                Text("Distance: \(distance, specifier: "%.1f") miles")
            }

            RatingView(rating: outfit.rating?.stars ?? 0)
            
            // Clothing Sections
            renderCategorySection(title: "Tops", items: outfit.clothing.tops)
            renderCategorySection(title: "Bottoms", items: outfit.clothing.bottoms)
            renderCategorySection(title: "Shoes", items: outfit.clothing.shoes)
            renderCategorySection(title: "Outerwear", items: outfit.clothing.outerwear)
            renderCategorySection(title: "Accessories", items: outfit.clothing.accessories)
            
            Spacer()
        }
        .padding()
    }
    
    @ViewBuilder
        func renderCategorySection(title: String, items: [ClothingItem]?) -> some View {
            if let items = items, !items.isEmpty {
                Section(header: Text(title)) {
                    ForEach(items) { item in
                        ClothingItemView(clothingItem: item)
                    }
                }
            }
        }
}
