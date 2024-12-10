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
    var lebenspunkte: Int
    let kampfstaerke: Int
    var ausdauer: Double
    var trefferquote: Double
    
    init(vorname: String, nachname: String, alter: Int, nationalitaet: String, lebenspunkte: Int, kampfstaerke: Int, ausdauer: Double, trefferquote: Double) {
        self.vorname = vorname
        self.nachname = nachname
        self.alter = alter
        self.nationalitaet = nationalitaet
        self.lebenspunkte = lebenspunkte
        self.kampfstaerke = kampfstaerke
        self.ausdauer = ausdauer
        self.trefferquote = trefferquote
      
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
