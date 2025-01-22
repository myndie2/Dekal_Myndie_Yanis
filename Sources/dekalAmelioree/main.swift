// The Swift Programming Language
// https://docs.swift.org/swift-book

import dekalLib

//-------------------------------------------------------------------------------------------------------------------------------------------------------
// Initialisation de la partie
//-------------------------------------------------------------------------------------------------------------------------------------------------------

//fond blanc devant noir.
print("\u{001b}[30;47m")
print("\u{001B}[2J")
title()

// --------------------------Type de la partie--------------------------

// choix du type de la partie
let TYPEPARTIE: TypePartie = .COMPLETE 


// ------------------------------Joueurs ------------------------------

// Choix du nombre de joueurs
let nombreJoueurs: Int = choixNombreJoueur(in: TYPEPARTIE)
// Tableau contenant les joueurs
var joueurs: [Joueur] = demanderNomsJoueurs(nombreJoueurs: nombreJoueurs, typePartie: TYPEPARTIE)


// ------------------------------Defausse------------------------------

// Initialisation de la défausse (tableau de deux éléments vide)
var defausse: [Carte?] = [Carte?](repeating: nil, count: nombreJoueurs)


// -------------------------------Tours--------------------------------

// Initialisation du nombre de tours à 1
var tour: Int = 1


// -------------------------------Paquet-------------------------------

// Création et mélange du paquet de cartes
var paquet: Paquet = Paquet(in: TYPEPARTIE)
paquet.melange()
// ditribution des cartes à chaque joueur
paquet.distribue(joueur: &joueurs)

// -------------------------------Manches------------------------------

// choix du nombre de manche
var nombreManche:Int = choixNombreManche()
var manche:Int = 1


//-------------------------------------------------------------------------------------------------------------------------------------------------------
// Déroulement de la partie
//-------------------------------------------------------------------------------------------------------------------------------------------------------

while manche <= nombreManche {
    //remise des tours à zéro.
    tour = 1
    // réinitialisation du paquet et redistribution.
    paquet = Paquet(in: TYPEPARTIE)
    paquet.melange()
    paquet.distribue(joueur: &joueurs)

    // Le jeu se passe pendant 16 tours
    while tour <= 16 {
        // Affichage de l'état actuel de la partie 
        print(affichePartie(joueurs, defausse))
        // nettoie le terminal après chaque tour.
        print("\u{001B}[2J")

    // --------------------------Choix des cartes---------------------------
        for k: Int in 0..<joueurs.count{ // choix des cartes
            
            var jk = joueurs[k] // on stocke le joueur dans une variable.
            print("Tour de \(jk.nomJoueur)")
                //couleur
            
            print("\u{001b}[\(31 + k),47m")//couleur par joueur.
            print(affichePartie(joueurs, defausse)) 
            //reset de la couleur du texte
            print("\u{001b}[30;47m") 

            //demande au joueur de choisir une carte
            print("\(jk.nomJoueur), Choisissez votre carte, Tour \(tour)/16, Manche \(manche)/\(nombreManche)")
            // le joueur choisit une carte
            // de 0 à 3 pour ligne et colonne
            var carte: Carte = choixCarteJoueur(joueur: &jk)

            // on met la carte choisie dans la defausse du jeu
            defausse[k] = carte 
            // on actualise les informations du joueur
            joueurs[k] = jk  
            print(affichePartie(joueurs, defausse))
        }

        // --------------------------Premier tour----------------------------

        if tour == 1 {
            // retire les optionnel sur toutes les valeurs
            let defausseNonNil: [Carte] = defausse.compactMap { $0 }
            // Trie de la liste des cartes par ordre croissant 
            var cardOrder: [Carte] = defausseNonNil.sorted()

            //--------------------------Vérification de doublon dans la défausse--------------------------------
            // si cartes i , j à la suite pareilles on pioche.
            // tant que cartes pioché ne sont pas différentes, on repioche.
            for i in 0..<cardOrder.count{
                for j in (i+1)..<cardOrder.count{
                    if cardOrder[i] == cardOrder[j] { 
                        //joueur i
                        //au tour 1 l'indice dans la liste des joueur correspond au numéro des joueurs.
                        var p1 = paquet.pioche(in: joueurs[i])
                        p1.defausse()
                        print("\(joueurs[cardOrder[i].appartiensA!-1].nomJoueur) pioche un\(p1)")
                        //joueur j
                        var p2 = paquet.pioche(in: joueurs[j])
                        p2.defausse()
                        print("\(joueurs[cardOrder[j].appartiensA!-1].nomJoueur) pioche un\(p2)")
                        while p1 == p2 {
                            //joueur i
                            p1 = paquet.pioche(in: joueurs[i])
                            p1.defausse()
                            print("\(joueurs[cardOrder[i].appartiensA!-1].nomJoueur) pioche un\(p1)")
                            //joueur j
                            p2 = paquet.pioche(in: joueurs[j])
                            p2.defausse()
                            print("\(joueurs[cardOrder[j].appartiensA!-1].nomJoueur) pioche un\(p2)")
                        }
                        if p1 > p2{
                            let tmp = cardOrder[i]
                            cardOrder[i] = cardOrder[j]
                            cardOrder[j] = tmp
                        }
                    }
                }
            } 
            // tableau pour stocker l'odre des joueurs
            var playerOrder: [Joueur] = [Joueur](repeating: Joueur(in: "tmp", in: .COMPLETE), count: joueurs.count) 
            // determination de l'ordre des joueurs en fonction de leurs cartes
            for i: Int in 0..<cardOrder.count{
                if cardOrder[i].appartiensA != nil {
                    // on met à jour l'odre des joueurs
                    playerOrder[i] = joueurs[cardOrder[i].appartiensA!-1] 
                }
            }
            joueurs = playerOrder 
        }

    // -------------Choix cartes defausse et sens de la poussée-------------

        for k: Int in 0..<joueurs.count{ 
            var jk: Joueur = joueurs[k]

            // Demande au joueur de choisir une carte dans la defausse
            // Soit 0, soit 1
            print("\(jk.nomJoueur), Choisissez une carte dans la défausse.")
            print(afficheDefausse(defausse))
            // Le joueur choisit une carte dans la defausse
            var choix: Carte = choixDefausseJoueur(&defausse,&jk)
            choix.appartiensA = k + 1
            // Demande au joueur de chosir le sens dans lequel il veut pousser la carte
            print("choisissez le sens dans lequel vous voulez pousser la carte.")
            // Le joueur choisit le sens 
            // il faut repondre {bas ou haut ou droite ou gauche} suivant ce qui est proposé
            let sens: Sens = choixSensJoueur(jk)

            jk.pousse(in: choix, in: sens)
            joueurs[k] = jk
        }
        // on passe au tour suivant 
        tour += 1
    }


    //-------------------------------------------------------------------------------------------------------------------------------------------------------
    // Fin de la partie, calcul des points
    //-------------------------------------------------------------------------------------------------------------------------------------------------------

    //affichage des grilles des joueurs
    print(afficherGrillesCoteACote(joueurs))
    // tableau pour stocker les scores des joueurs
    var point : [Int] = [Int](repeating: 0, count: joueurs.count)
    // variable pour stocker l'indice du joueur avec le score minimal
    var indexMin: Int = 0

    // Calcul des scores de chaque joueur et determination du gagnant 
    for i: Int in 0..<joueurs.count{
        // on récupère le score du joueur
        point[i]=joueurs[i].scoreJoueur
        // affichage des scores
        print("\(joueurs[i].nomJoueur) : \(point[i])")
        // si le score du joueur est inférieur au score actuel du gagnant
        if point[i] < joueurs[indexMin].scoreJoueur {
            indexMin = i
        }
    }

    // affichage du nom du gagnant
    print(joueurs[indexMin].nomJoueur + " a gagné")

    manche += 1
}
// réinitialisation couleur terminal.
print("\u{001b}[0;0m")