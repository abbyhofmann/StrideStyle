//
//  ClothingItemView.swift
//  StrideStyle
//
//  Created by Abby Hofmann on 5/5/26.
//
import SwiftUI

struct ClothingItemView: View {
    let clothingItem: ClothingItem

    var body: some View {
        HStack(spacing: 2) {
            Image(clothingItem.clothingItemIcon)
                .foregroundColor(.gray.opacity(0.3))
            VStack(spacing: 2) {
                Text("\(clothingItem.brand ?? "Unknown Brand")")
                Text("\(clothingItem.model ?? "Unknown Model")")
            }
        }
    }
}
