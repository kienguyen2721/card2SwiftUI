//
//  Card.swift
//  PracticeSwiftData
//
//  Created by Nguyễn Trung Kiên on 21/11/25.
//

import Foundation
import SwiftUI
import SwiftData

import Foundation

struct Card: Identifiable, Codable, Hashable {
    var id: String = UUID().uuidString
    var creatAt: Date = Date()
    
    var catalog_code: String = ""
    var descriptionDetail: String = ""
    var league: String = ""
    var min_price: Double = 0
    var name: String = ""
    var max_price: Double = 0
    
    var market_items: [Market] = []
    
    var country: String = ""
    var language: String = ""
    var type: String = ""
    var image: String = ""
    var sport: String = ""
    var series: String = ""
    var season: String = ""
    
    var currency: String = ""
    var rarity: String = ""
    var condition: String = ""

    // MARK: - CodingKeys 
    enum CodingKeys: String, CodingKey {
        case catalog_code
        case descriptionDetail = "description"
        case league
        case min_price
        case name
        case max_price
        case market_items
        case country
        case language
        case type
        case image
        case sport
        case series
        case season
        case currency
        case rarity
        case condition
    }
}
extension Card {
    func toDictionary() -> [String: String] {
        let keys = ["Type","Game", "Year","Country", "Series","Rarity","Condition","Description", "Language"]
        let values = [type, sport, season, country, series, rarity, condition, descriptionDetail, language]
        
        var dictionary: [String: String] = [:]
        for (i, key) in keys.enumerated() {
            dictionary[key] = values[i]
        }
        return dictionary
    }
    func getPrice() -> String {
        let min = floor(min_price * 100) / 100
        let max = floor(max_price * 100) / 100

        if min == 0 || max == 0 {
            return "We couldn't find any price for this product."
        }
        return "\(currency)\(min) - \(currency)\(max)"
    }
    
}

