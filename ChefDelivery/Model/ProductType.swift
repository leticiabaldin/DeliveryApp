//
//  ProductType.swift
//  ChefDelivery
//
//  Created by Leticia Baldin Galvani on 31/07/25.
//

import Foundation

struct ProductType: Identifiable {
    let id: Int
    let name: String
    let description: String
    let image: String
    let price: Double
    
    var formattedPrice: String {
        return "R$" + price.formatePrice() //chama o método que formata
    }
}
