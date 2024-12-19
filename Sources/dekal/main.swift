// The Swift Programming Language
// https://docs.swift.org/swift-book

import dekalLib

let TYPEPARTIE:TypePartie = .SIMPLIFIEE //choixTypePartie()

var j:Joueur = choixNomJoueur(TYPEPARTIE)
var j2:Joueur = choixNomJoueur(TYPEPARTIE)

var joueurs: [Joueur] = [j,j2]


var defausse: [Carte?] = [Carte?](repeating: nil, count: 2)
// en faire une struct ?
// var elements [Carte?]
// init typePartie
// func sort
// func ajouter
// func retirer(index)
// var count
// var isFull

var tour: Int = 1

// création du paquet de la partie.
var paquet: Paquet = Paquet(in: TYPEPARTIE)
paquet.melange()
// ditribution des cartes à chaque joueur
paquet.distribue(joueur: &joueurs)

//print(afficherGrillesCoteACote([j,j,j,j]))


//on trie la défausse.

//partie
while tour <= 9 {
    print(affichePartie(joueurs, defausse))
    print("\u{001b}[1;0m")// fond blanc text noir 
    print("\u{001B}[2J") // nettoie le terminal

    for k: Int in 0..<joueurs.count{ // choix des cartes
        
        var jk = joueurs[k] // on stocke le joueur dans une variable.
        print("Tour de \(jk.nomJoueur)")
            //couleur
        print("\u{001b}[1;31m")//rouge gras

        print(affichePartie(joueurs, defausse))
        //print(jk.affiche)
        print("\u{001b}[0;0m") //reset couleur
        print("\(jk.nomJoueur), Choisissez votre carte, Tour \(tour)/9")

        let carte = choixCarteJoueur(joueur: &jk)
        print(jk.choixJoueur)
        defausse[k] = carte // on met la carte dans la défausse 
        joueurs[k] = jk // on actualise les changements dans le joueur
        
        print(affichePartie(joueurs, defausse))
    }
    // premier tour.
    //ici defausse pleine.
    if tour == 1 {
        let defausseNonNil = defausse.compactMap { $0 } // retire les optionnel sur toutes les valeurs
        let cardOrder = defausseNonNil.sorted() // trie de la liste en fonction de la valeur des cartes 
        var playerOrder = [Joueur](repeating: Joueur(in: "tmp", in: .SIMPLIFIEE), count: joueurs.count) 
        for i in 0..<cardOrder.count{
            if cardOrder[i].appartiensA != nil {
                playerOrder[i] = joueurs[cardOrder[i].appartiensA!-1] // on a l'ordre de jeu gràce aux cartes.
            }
        }
        joueurs = playerOrder 
    }

    for k: Int in 0..<joueurs.count{ // choix des cartes dans la défausse puis chaque joueur pousse
        var jk = joueurs[k]
        
        print("\(jk.nomJoueur), Choisissez une carte dans la défausse.")
        print(afficheDefausse(defausse))
        let choix: Carte = choixDefausseJoueur(&defausse,&jk)

        print("choisissez le sens dans lequel vous voulez pousser la carte.")
        let sens: Sens = choixSensJoueur(jk)

        print(sens)
        jk.pousse(in: choix, in: sens)
        
        joueurs[k] = jk
    }

    tour += 1
}

//calcul des points 
print(afficherGrillesCoteACote(joueurs))
var point : [Int] = [Int](repeating: 0, count: joueurs.count)
var pointMin : Int = joueurs[0].scoreJoueur
for i in 0..<joueurs.count{
    point[i]=joueurs[i].scoreJoueur
    print("\(joueurs[i].nomJoueur) : \(point[i])")
    if point[i] > pointMin {
        pointMin = i
    }
}

print(joueurs[pointMin].nomJoueur + " a gagné")

