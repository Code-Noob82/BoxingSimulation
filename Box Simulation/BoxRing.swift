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
        let outdoor: Bool
    init(name: String, land: String, anzahlZuschauer: Int, outdoor: Bool) {
        self.name = name
        self.land = land
        self.anzahlZuschauer = anzahlZuschauer
        self.outdoor = outdoor
    }
}
