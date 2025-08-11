//
//  Double+.swift
//  ChefDelivery
//
//  Created by Leticia Baldin Galvani on 31/07/25.
//

import Foundation

extension Double {
    func formatePrice() -> String {
        let formattedString = String(format: "%.2f", self)
        return formattedString.replacingOccurrences(of: ".", with: ",")
    }
}
