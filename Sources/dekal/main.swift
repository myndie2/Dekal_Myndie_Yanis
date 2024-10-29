// The Swift Programming Language
// https://docs.swift.org/swift-book

var p: PlateauProtocol = Plateau(in:4)
p.pousse(in: Carte(in: 10), in: 3, in: 3, in: .GAUCHE)
print(p.affiche())

var tour = 0
var paquet = Paquet(in:.SIMPLIFIEE)



var j: Joueur = Joueur(in:"Yanis",in: .SIMPLIFIEE)
var j2:Joueur = Joueur(in: "Myndie", in: .SIMPLIFIEE)
var joueur: [JoueurProtocol] = [j,j2]

paquet.melange()
paquet.distribue(joueur: &joueur)

print(joueur[0].affiche())
print(joueur[1].affiche())

var defausse: [CarteProcotol?] = [CarteProcotol?](repeating: nil, count: 2)

func choix() -> (Int,Int){
    var x : Int = Int(readLine()!) ?? 0
    var y : Int = Int(readLine()!) ?? 0
    while x > 2 || y > 2{
        x = Int(readLine()!) ?? 0
        y = Int(readLine()!) ?? 0
    }
    return (x,y)
}

var ordre = 1

while tour <= 9 {
    ordre = 0
    while ordre < 2{
        let choix: (Int, Int) = choix()
        joueur[ordre].choixJoueur = choix 
        joueur[ordre].defausse(in: choix.0, in: choix.1)
        print(joueur[ordre].affiche())
        ordre += 1
    }
    tour += 1
}

