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
        self.rundenZahl = Int.random(in: 1...10)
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
    
    //Aufgabe 4.3
    mutating func fight(){
        print ("Der Kampf beginnt in der \(name) heute zwischen \(boxer1.vorname) und \(boxer2.vorname)")
        var round = 1
        while boxer1.lebenspunkte > 0 && boxer2.lebenspunkte > 0 && boxer1.ausdauer > 0 && boxer2.ausdauer > 0 && round <= rundenZahl{
            print ("Fight in Runde \(round)")
            if Bool.random(){
                print ("\(boxer1.vorname) greift \(boxer2.vorname) an")
                boxer2.lebenspunkte -= boxer1.kampfstaerke
                boxer1.ausdauer -= Double(Int.random(in: 1...10))
            }else{
                print ("\(boxer2.vorname) greift \(boxer1.vorname) an")
                boxer1.lebenspunkte -= boxer2.kampfstaerke
                boxer2.ausdauer -= Double(Int.random(in: 1...10))
            }
            if boxer1.lebenspunkte <= 0{
                print ("\(boxer1.vorname) geht KO. \(boxer2.vorname) gewinnt den Kampf!")
            }
            if boxer2.lebenspunkte <= 0{
                print ("\(boxer2.vorname) geht KO. \(boxer1.vorname) gewinnt den Kampf!")
            }
            if boxer1.ausdauer <= 0{
                print ("\(boxer1.vorname) gibt auf. \(boxer2.vorname) gewinnt den Kampf!")
            }
            if boxer2.ausdauer <= 0{
                print ("\(boxer2.vorname) gibt auf. \(boxer1.vorname) gewinnt den Kampf!")
            }
            round += 1
        }
        if round >= rundenZahl{
            print ("Der Kampf geht unentschieden zu Ende!")
        }
        print ("Der Kampf ist vorbei - Vielen Dank fürs zuschauen!")
    }
}
func neuerBoxer (boxingring: BoxingRing, neuerBoxer: Boxer)-> BoxingRing{
    var copyboxingring = boxingring
    copyboxingring.boxer1 = neuerBoxer
    return copyboxingring
}


