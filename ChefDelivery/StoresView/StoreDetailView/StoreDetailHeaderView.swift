//
//  StoreDetailHeaderView.swift
//  ChefDelivery
//
//  Created by Leticia Baldin Galvani on 01/08/25.
//

import SwiftUI

struct StoreDetailHeaderView: View {
    
    let store: StoreType
    
    var body: some View {
        VStack {
            VStack(alignment: .leading) {
                Image(store.headerImage)
                    .resizable()
                    .scaledToFit()
                
                HStack {
                    Text(store.name)
                        .font(.title)
                        .fontWeight(.bold)
                    Spacer()
                    Image(store.logoImage)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                
                HStack(spacing: 8) {
                    Text(store.location)
                    Spacer()
                    ForEach(1...store.stars, id: \.self) { _ in
                        Image(systemName: "star.fill")
                            .foregroundColor(.yellow)
                            .font(.caption)
                    }
                }
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
            }
        }
    }
}

#Preview {
    StoreDetailHeaderView(store: storesMock[0])
}
