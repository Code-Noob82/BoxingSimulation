import Foundation

print("Hello, World!")

/*"Das Sportinstitut beauftragt die Entwicklung einer Boxsimulation.
 In dieser Anwendung sollen Boxer mit individuellen Attributen wie Stärke,
 Lebenspunkte und Präzision erstellt werden können. Es ist erforderlich,
 dass diese Boxer in simulierten Kämpfen gegeneinander antreten können und
 ein Sieger anhand der jeweiligen Attribute berechnet wird. Zusätzlich soll die
 Anwendung eine Trainingsfunktion enthalten, durch die Boxer ihre Stärke und
 andere Fähigkeiten durch gezieltes Training verbessern können."
 */

print("-----------------Aufgabe 1.1-----------------------")

//"Als Produktmanager im Institut, benötige ich ein Struct namens Boxer, damit wir die relevanten Daten der Boxer in unserer Simulation präzise modellieren können."

var muhammedAli: Boxer = Boxer(
    vorname: "Muhammed",
    nachname: "Ali",
    alter: 30,
    nationalitaet: "Türkei",
    weakness: .balance,
    lebenspunkte: 9000,
    kampfstaerke: 100,
    ausdauer: 90,
    trefferquote: 80
)
var mikeTyson: Boxer = Boxer(
    vorname: "Mike",
    nachname: "Tyson",
    alter: 29,
    nationalitaet: "USA",
    weakness: .deckung,
    lebenspunkte: 8000,
    kampfstaerke: 90,
    ausdauer: 90,
    trefferquote: 80
)


print("-----------------Aufgabe 1.3-----------------------")

//"Als Anwender möchte ich, dass zwei Boxer und zwei Boxringe – einer für den Außenbereich undeiner für den Innenbereich – erstellt werden, sodass die Boxer in beiden Umgebungen gegeneinander antreten können."

var madisonSquareGarden: BoxingRing = BoxingRing(
    name: "Madison Square Garden",
    land: "USA",
    anzahlZuschauer: 19500,
    location: .gym,
    boxer1: muhammedAli,
    boxer2: mikeTyson,
    wetter: .sonnig
)
var arenaParisNord: BoxingRing = BoxingRing(
    name: "Arena Paris Nord, Stade Roland Garros",
    land: "Paris",
    anzahlZuschauer: 15000,
    location: .außen,
    boxer1: muhammedAli,
    boxer2: mikeTyson,
    wetter: .bedeckt
)

print ("Guten Tag zum heutigen Kampf in der Arena \(madisonSquareGarden.name), wo \(mikeTyson.vorname) \(mikeTyson.nachname) und \(muhammedAli.vorname) \(muhammedAli.nachname) gegeneinander antreten werden!")

print("-----------------Aufgabe 1.4-----------------------")


bestimmeFavoriten(boxer1: muhammedAli, boxer2: mikeTyson)

print ("--------------Aufgabe 2.1--------------")

muhammedAli.description()
mikeTyson.description()
muhammedAli.geburtstag()
muhammedAli.description()
muhammedAli.kapfkraft()
muhammedAli.regeneration()
muhammedAli.description()
mikeTyson.geburtstag()
mikeTyson.description()
mikeTyson.kapfkraft()
mikeTyson.regeneration()
mikeTyson.description()
print (arenaParisNord.boxer1.vorname)
print (neuerBoxer(boxingring: arenaParisNord, neuerBoxer: mikeTyson))
arenaParisNord.druckeRunden()
madisonSquareGarden.druckeRunden()
arenaParisNord.druckeWetter()
madisonSquareGarden.druckeWetter()
print (arenaParisNord.location.rawValue)
muhammedAli.schwäche()
print ("------------Aufgabe 4.2-------------------")
print ("Aktuelle Anzahl Boxer \(Boxer.count)")

var LoganPaul: Boxer = Boxer(
    vorname: "Logan",
    nachname: "Paul",
    alter: 32,
    nationalitaet: "USA",
    weakness: .beinarbeit,
    lebenspunkte: 8000,
    kampfstaerke: 90,
    ausdauer: 90,
    trefferquote: 80
)
print ("Aktuelle Anzahl Boxer \(Boxer.count)")
print ("--------Aufgabe 4.3---------------")
madisonSquareGarden.fight()
