//
//  Item.swift
//  300Abs
//
//  Created by Артем Алесенко on 21.04.2026.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
