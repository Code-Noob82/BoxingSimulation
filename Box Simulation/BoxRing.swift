//
//  BoxRing.swift
//  Box Simulation
//
//  Created by Dominik Baki on 09.12.24.
//

import Foundation

struct BoxingRing {
        let name: String
        let land: String
        let anzahlZuschauer: Int
        let location: Location
        let rundenZahl: Int
        var wetter: Wetter
        var boxer1: Boxer
        var boxer2: Boxer
    init(name: String, land: String, anzahlZuschauer: Int, location: Location, boxer1: Boxer, boxer2: Boxer, wetter: Wetter) {
        self.name = name
        self.land = land
        self.anzahlZuschauer = anzahlZuschauer
        self.location = location
        self.rundenZahl = Int.random(in: 1...4)
        self.wetter = wetter
        self.boxer1 = boxer1
        self.boxer2 = boxer2
    }
    func druckeRunden(){
        switch rundenZahl{
        case 1:
            print ("Der Kampf ist heute nach \(rundenZahl) vorbei!")
        case 2:
            print ("Heute geht der Kampf \(rundenZahl) Runden!")
        case 3:
            print ("Der Kampf geht heute \(rundenZahl)!")
        case 4:
            print ("Insgesamt geht der Kampf heute \(rundenZahl) Runden!")
        default: print ("Ungültige Rundenanzahl")
        }

    }
    func druckeWetter(){
        switch wetter{
        case .sonnig:
                print ("Das Wetter ist heute schön \(wetter)")
        case .regen:
            print ("Das Wetter ist heute \(wetter)")
        case .bedeckt:
            print ("Der Himmel ist heute \(wetter)")
        }
    }
    mutating func standort(neuerStandort: Location)-> Location{
    var neuerOrt = location
        neuerOrt = neuerStandort
        return neuerOrt
    }
}
func neuerBoxer (boxingring: BoxingRing, neuerBoxer: Boxer)-> BoxingRing{
    var copyboxingring = boxingring
    copyboxingring.boxer1 = neuerBoxer
    return copyboxingring
}
