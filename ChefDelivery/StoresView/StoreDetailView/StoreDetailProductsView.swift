//
//  StoreDetailProductsView.swift
//  ChefDelivery
//
//  Created by Leticia Baldin Galvani on 01/08/25.
//

import SwiftUI

struct StoreDetailProductsView: View {
    
    let products: [ProductType]
    @State private var selectedProduct: ProductType? // optional
    
    var body: some View {
        VStack(alignment: .leading){
            Text("Produtos")
                .font(.title2)
                .bold()
                .padding()
            
            ForEach(products) { product in
                Button{
                    selectedProduct = product
                } label: {
                    StoreDetailProductItemView(product: product)
                    
                }
                .sheet(item: $selectedProduct) { product in //modal
                    ProductDetailView(product: product)
                    //toda vez que sofre alteração, a tela é recarregada
                }
            }
        }
    }
    
   
}
#Preview {
    StoreDetailProductsView(products: storesMock[0].products)
}
