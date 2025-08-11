//
//  NavigationBar.swift
//  ChefDelivery
//
//  Created by Leticia Baldin Galvani on 29/07/25.
//

import SwiftUI

struct NavigationBarView: View {
    var body: some View {
        HStack{ // horizonal stackview
            Spacer()
            Button("R. Vergueiro, 3185") {
               
            }
            .font(.subheadline)
            .fontWeight(.semibold)
            .foregroundColor(.black)
            
            Spacer()
            
            Button(action: {}, label: {
                Image(systemName: "bell.badge")
                    .foregroundColor(.red)
                    .font(.title3)
            })
        }
    }
}

#Preview {
    NavigationBarView()
        .previewLayout(.sizeThatFits)
        .padding()
}
