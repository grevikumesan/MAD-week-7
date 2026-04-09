//
//  PetViewModel.swift
//  0706012410021_week7_tamagochi
//
//  Created by student on 09/04/26.
//

import Foundation
import Combine

class PetViewModel: ObservableObject {
    @Published var pet: Pet = Pet.defaultPet()
    @Published var lastChangeMessage: String = ""
    
    private var timer: Timer?
    private let drainAmount: Double = 5
    private let drainInterval: TimeInterval = 3
    
    init() {
        startTimer()
    }
    
    func play() {
        guard pet.isAlive else { return }
        let funGain     = Double.random(in: 20...40)
        let moneyGain   = Double.random(in: 20...30)
        let energyLoss  = Double.random(in: 10...15)
        let cleanLoss   = Double.random(in: 10...15)
        
        pet.fun.increase(by: funGain)
        pet.money += moneyGain
        pet.energy.decrease(by: energyLoss)
        pet.cleanliness.decrease(by: cleanLoss)
        
        lastChangeMessage = "+\(Int(funGain)) Fun +\(Int(moneyGain)) Wallet -\(Int(energyLoss)) Energy -\(Int(cleanLoss)) Cleanliness"
    }
    
    func feed() {
        guard pet.isAlive else { return }
        guard pet.money >= 5 else {
            lastChangeMessage = "Not enough money to feed!"
            return
        }
        let hungerGain  = Double.random(in: 20...40)
        let cleanLoss   = Double.random(in: 10...15)
        
        pet.hunger.increase(by: hungerGain)
        pet.cleanliness.decrease(by: cleanLoss)
        pet.money -= 5
        
        lastChangeMessage = "+\(Int(hungerGain)) Hunger -$5 Wallet -\(Int(cleanLoss)) Cleanliness"
    }
    
    func clean() {
        guard pet.isAlive else { return }
        let cleanGain   = Double.random(in: 20...40)
        let funLoss     = Double.random(in: 10...15)
        let energyLoss  = Double.random(in: 10...15)
        
        pet.cleanliness.increase(by: cleanGain)
        pet.fun.decrease(by: funLoss)
        pet.energy.decrease(by: energyLoss)
        
        lastChangeMessage = "+\(Int(cleanGain)) Cleanliness -\(Int(funLoss)) Fun - \(Int(energyLoss)) Energy"
    }
    
    func rest() {
        guard pet.isAlive else { return }
        let energyGain  = Double.random(in: 20...40)
        let funLoss     = Double.random(in: 10...15)
        let hungerLoss  = Double.random(in: 10...15)
        
        pet.energy.increase(by: energyGain)
        pet.fun.decrease(by: funLoss)
        pet.hunger.decrease(by: hungerLoss)
        
        lastChangeMessage = "+\(Int(energyGain)) Energy -\(Int(funLoss)) Fun - \(Int(hungerLoss)) Hunger"
    }
    
    func revive() {
        pet.money = 0
        let halfMax = pet.hunger.maxValue / 2
        pet.hunger.value = halfMax
        pet.cleanliness.value = halfMax
        pet.fun.value = halfMax
        pet.energy.value = halfMax
        pet.isDead = false
        lastChangeMessage = "Pet revived at half stats!"
        startTimer()
    }
    
    func upgradeStat(_ statType: StatType, cost: Double = 50) {
        guard pet.money >= cost else { return }
        pet.money -= cost
        
        switch statType {
        case .hunger:
            pet.hunger.maxValue += 25
        case .cleanliness:
            pet.cleanliness.maxValue += 25
        case .fun:
            pet.fun.maxValue += 25
        case .energy:
            pet.energy.maxValue += 25
        }
    }
    
    func canAfford(_ cost: Double) -> Bool {
        pet.money >= cost
    }
    
    private func startTimer() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: drainInterval, repeats: true) { [weak self] _ in
            self?.drainStats()
        }
    }
    
    private func drainStats() {
        guard pet.isAlive else {
            timer?.invalidate()
            return
        }
        pet.hunger.decrease(by: drainAmount)
        pet.cleanliness.decrease(by: drainAmount)
        pet.fun.decrease(by: drainAmount)
        pet.energy.decrease(by: drainAmount)
        checkDeath()
    }
    
    private func checkDeath() {
        if pet.hunger.value <= 0 || pet.cleanliness.value <= 0 || pet.fun.value <= 0 || pet.energy.value <= 0 {
            pet.isDead = true
            timer?.invalidate()
        }
    }
    
    enum StatType: CaseIterable {
        case hunger, cleanliness, fun, energy
        
        var label: String {
            switch self {
            case .hunger        : return "Hunger"
            case .cleanliness   : return "Cleanliness"
            case .fun           : return "Fun"
            case .energy        : return "Energy"
            }
        }
        
        var icon: String {
            switch self {
            case .hunger        : return "fork.knife"
            case .cleanliness   : return "sparkles"
            case .fun           : return "figure.run"
            case .energy        : return "moon.fill"
            }
        }
        
        var color: String {
            switch self {
            case .hunger        : return "orange"
            case .cleanliness   : return "blue"
            case .fun           : return "pink"
            case .energy        : return "purple"
            }
        }
    }
}
