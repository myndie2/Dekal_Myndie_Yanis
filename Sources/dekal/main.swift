// The Swift Programming Language
// https://docs.swift.org/swift-book

@testable import dekalLib


var j = Joueur(in:"Yanis",in: .SIMPLIFIEE)
var j2:Joueur = Joueur(in: "Myndie", in: .SIMPLIFIEE)

var joueurs: [JoueurProtocol] = [j,j2]

var defausse = [CarteProcotol?](repeating: nil, count: 2)
var tour: Int = 1
var ordre: Int = 0

// ditribution des cartes à chaque joueur

// création du paquet de la partie.
var paquet: Paquet = Paquet(in: .SIMPLIFIEE)
paquet.melange()
print(paquet.affiche())
paquet.distribue(joueur: &joueurs)

while tour <= 9 {
    //print("\u{001B}[2J") // nettoie le terminal
    for k: Int in 0..<joueurs.count{ // choix des cartes
        
        var jk = joueurs[k]
        print("Tour de \(jk.nomJoueur)")

        afficherGrillesCoteACote(joueurs)
        //print(jk.affiche())
        print("\(jk.nomJoueur), Choisissez votre carte, Tour \(tour)/9")

        jk.choixJoueur = choixCarteJoueur(joueur: &jk)
        defausse[k] = jk.defausse(in: jk.choixJoueur.0, in: jk.choixJoueur.1)

        
        //print(jk.affiche())
        

        joueurs[k] = jk
        
        afficherGrillesCoteACote(joueurs)
    }

    for k: Int in 0..<joueurs.count{ // choix des cartes dans la défausse puis chaque joueur pousse
        var jk = joueurs[k]
        print("\(jk.nomJoueur), Choisissez une carte dans la défausse.")

        for i in defausse{
            if let j:CarteProcotol = i {
                print(j.affiche())
            }
        }

        print("Choisissez une carte dans la défausse.")
        var choix: CarteProcotol = choixDefausseJoueur(&defausse,&jk)
        print("choisissez le sens dans lequel vous voulez pousser la carte.")
        var sens: Sens = choixSensJoueur()

        print(sens)
        jk.plateauJoueur = jk.plateauJoueur.pousse(in: choix, in: jk.choixJoueur.0, in: jk.choixJoueur.1, in: sens)
        
        joueurs[k] = jk
    }

    tour += 1
}

//calcul des points 

