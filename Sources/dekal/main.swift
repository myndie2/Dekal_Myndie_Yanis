// The Swift Programming Language
// https://docs.swift.org/swift-book

@testable import dekalLib

var p: PlateauProtocol = Plateau(in:4)
p.pousse(in: Carte(in: 10), in: 3, in: 3, in: .GAUCHE)
print(p.affiche())

var j = Joueur(in:"Yanis",in: .SIMPLIFIEE)
var j2:Joueur = Joueur(in: "Myndie", in: .AMELIOREE)
print(j.affiche())
print(j2.affiche())

