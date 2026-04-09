//
//  Pet.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import Foundation

struct Pet {
    var name        : String
    var imageName   : String
    var hunger      : Stat
    var cleanliness : Stat
    var fun         : Stat
    var energy      : Stat
    var money       : Double
    var isDead      : Bool
    
    var isAlive: Bool { !isDead }

    static func defaultPet() -> Pet {
        let defaultStat = Stat(value: 150, maxValue: 150)
        return Pet(
            name        : "Inezza",
            imageName  : "inezza",
            hunger      : defaultStat,
            cleanliness : defaultStat,
            fun         : defaultStat,
            energy      : defaultStat,
            money       : 100,
            isDead      : false
        )
    }
}


