//
//  Market.swift
//  PracticeSwiftData
//
//  Created by Nguyễn Trung Kiên on 21/11/25.
//

import Foundation

struct Market: Identifiable, Codable, Hashable {
    var id: String = UUID().uuidString
    var title: String = ""
    var link: String = ""
    var thumbnail: String = ""
    var price: Int = 0
}
