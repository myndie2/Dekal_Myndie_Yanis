// The Swift Programming Language
// https://docs.swift.org/swift-book

import dekalLib

let TYPEPARTIE = choixTypePartie()

var j:Joueur = choixNomJoueur(TYPEPARTIE)
var j2:Joueur = choixNomJoueur(TYPEPARTIE)

var joueurs: [Joueur] = [j,j2]

var defausse: [Carte?] = [Carte?](repeating: nil, count: 2)
var tour: Int = 1

// ditribution des cartes à chaque joueur

// création du paquet de la partie.
var paquet: Paquet = Paquet(in: TYPEPARTIE)
paquet.melange()
print(paquet.affiche())
paquet.distribue(joueur: &joueurs)

//print(afficherGrillesCoteACote([j,j,j,j]))

//partie
while tour <= 9 {
    print(affichePartie(joueurs, defausse))
    print("\u{001b}[1;0m")// fond blanc text noir 
    print("\u{001B}[2J") // nettoie le terminal

    for k: Int in 0..<joueurs.count{ // choix des cartes
        
        var jk = joueurs[k]
        print("Tour de \(jk.nomJoueur)")
            //couleur
        print("\u{001b}[1;31m")//rouge gras

        print(affichePartie(joueurs, defausse))
        //print(jk.affiche())
        print("\u{001b}[0;0m") //reset couleur
        print("\(jk.nomJoueur), Choisissez votre carte, Tour \(tour)/9")

        jk.choixJoueur = choixCarteJoueur(joueur: &jk)
        defausse[k] = jk.defausse(in: jk.choixJoueur.0, in: jk.choixJoueur.1)

        
        //print(jk.affiche())
        

        joueurs[k] = jk
        
        print(affichePartie(joueurs, defausse))
    }

    for k: Int in 0..<joueurs.count{ // choix des cartes dans la défausse puis chaque joueur pousse
        var jk = joueurs[k]
        
        print("\(jk.nomJoueur), Choisissez une carte dans la défausse.")
        print(afficheDefausse(defausse))
        var choix: Carte = choixDefausseJoueur(&defausse,&jk)

        print("choisissez le sens dans lequel vous voulez pousser la carte.")
        var sens: Sens = choixSensJoueur(jk)

        print(sens)
        jk.plateauJoueur = jk.plateauJoueur.pousse(in: choix, in: jk.choixJoueur.0, in: jk.choixJoueur.1, in: sens)
        
        joueurs[k] = jk
    }

    tour += 1
}

//calcul des points 
print(afficherGrillesCoteACote(joueurs))
var point : [Int] = [Int](repeating: 0, count: 2)
for i in 0..<joueurs.count{
    point[i]=joueurs[i].plateauJoueur.calculPointPlateau()
    print("\(joueurs[i].nomJoueur) : \(point[i])")
}


