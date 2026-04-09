//
//  Stat.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import Foundation

struct Stat {
    var value       : Double
    var maxValue    : Double
    
    var percentage  : Double {
        guard maxValue > 0 else {
            return 0
        }
        return value / maxValue
    }
    
    mutating func increase(by amount: Double) {
        value = min(value + amount, maxValue)
    }
    
    mutating func decrease(by amount: Double) {
        value = max(value - amount, 0)
    }
}
