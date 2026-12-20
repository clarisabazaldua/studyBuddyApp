//
//  Item.swift
//  StudyBuddy
//
//  Created by Clarisa Bazaldua on 20/12/26.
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
