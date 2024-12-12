//
//  Enums.swift
//  Box Simulation
//
//  Created by Dominik Baki on 11.12.24.
//

import Foundation

enum Wetter: String{
    case sonnig = "Das Wetter ist sonnig"
    case regen = "Das Wetter ist regnerisch"
    case bedeckt = "Das Wetter ist bedeckt"
}

enum Location: String{
    case halle = "Der Boxring ist in einer Halle"
    case gym = "Der Boxring steht in einem Fitnessstudio"
    case außen = "Der Boxring steht im Außenbereich"
}

enum Weakness: String{
    case linkerSchlag = "Der Boxer hat einen schwachen linken Schlag"
    case rechnerSchlag = "Der Boxer hat einen schwachen rechnten Schlag"
    case balance = "Der Boxer hat eine schlechte Balance"
    case beinarbeit = "Der Boxer hat eine schlechte Beinarbeit"
    case deckung = "Der Boxer hat eine schlechte Deckung"
}
