//
//  Boxer.swift
//  Box Simulation
//
//  Created by Dominik Baki on 09.12.24.
//

import Foundation

struct Boxer{
    let vorname: String
    let nachname: String
    var alter: Int
    let nationalitaet: String
    private var weakness: Weakness
    var lebenspunkte: Int{
        didSet {
            if lebenspunkte < oldValue {
                print ("AUA! 😣")
            }
        }
    }
    var kampfstaerke: Int
    var ausdauer: Double{
        didSet {
            if ausdauer < oldValue {
                print ("Puh! 😤")
            }else {
                print ("Aaah 😌")
            }
            print("Ausdauer geändert von \(oldValue) zu \(ausdauer)")
        }
    }
    var trefferquote: Double
    static var count: Int = 0
    
    init(vorname: String, nachname: String, alter: Int, nationalitaet: String, weakness: Weakness, lebenspunkte: Int, kampfstaerke: Int, ausdauer: Double, trefferquote: Double) {
        self.vorname = vorname
        self.nachname = nachname
        self.alter = alter
        self.nationalitaet = nationalitaet
        self.weakness = weakness
        self.lebenspunkte = lebenspunkte
        self.kampfstaerke = kampfstaerke
        self.ausdauer = ausdauer
        self.trefferquote = trefferquote
        Boxer.count += 1
      
    }
    func description() {
        print("Boxer: \(self.vorname) \(self.nachname)")
        print("Alter: \(self.alter)")
        print("Nationalität: \(self.nationalitaet)")
        print("Kampfkraft: \(self.kampfstaerke)")
        print("Ausdauer: \(self.ausdauer)")
        print("Trefferquote: \(self.trefferquote)%")
    }
    mutating func geburtstag(){
        alter += 1
    }
    mutating func kapfkraft(){
        kampfstaerke += 10
        ausdauer -= 10
        if ausdauer < 9{
            return
        }
    }
    mutating func regeneration(){
        ausdauer += Double(Int.random(in: 1...9))
    }
    func schwäche(){
        print (weakness.rawValue)
    }
}

func bestimmeFavoriten(boxer1: Boxer, boxer2: Boxer) {
    let gesamtwertBoxer1 = boxer1.lebenspunkte + boxer1.kampfstaerke + Int(boxer1.ausdauer) + Int(boxer1.trefferquote)
    let gesamtwertBoxer2 = boxer2.lebenspunkte + boxer2.kampfstaerke + Int(boxer2.ausdauer) + Int(boxer2.trefferquote)
    
    if gesamtwertBoxer1 > gesamtwertBoxer2 {
        print("Als Favoriten sehen die Wettbüros \(boxer1.vorname) \(boxer1.nachname)")
    } else if gesamtwertBoxer1 < gesamtwertBoxer2 {
        print("Als Favoriten sehen die Wettbüros\(boxer2.vorname) \(boxer2.nachname)")
    } else {
        print("Beide Boxer haben die gleichen Chancen.")
    }
}




func boxerGetOlder() {
    print("Boxer \(muhammedAli.vorname) \(muhammedAli.nachname) ist ein Boxer der \(muhammedAli.nationalitaet)")
}


