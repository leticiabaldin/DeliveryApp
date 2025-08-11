//
//  StoreDetailview.swift
//  ChefDelivery
//
//  Created by Leticia Baldin Galvani on 31/07/25.
//

import SwiftUI

struct StoreDetailview: View {
    
    let store: StoreType
    @Environment(\.presentationMode) var presentationMode
   
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading) {
                StoreDetailHeaderView(store: store)
               
                StoreDetailProductsView(products: store.products)
            }
        }
        .navigationTitle(store.name)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden()
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    presentationMode.wrappedValue.dismiss() // Volta para a tela anterior
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "cart")
                        Text("Lojas")
                    }
                    .foregroundColor(Color("ColorRed"))
                }
            }
        }
    }
}

#Preview {
    StoreDetailview(store: storesMock[0])
}
