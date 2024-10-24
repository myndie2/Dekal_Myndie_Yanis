/*
Le code ici n'est pas fait pour être executé.
Il s'agit de code déja exécuté pour réaliser les tests de chaque fonctions de chaque classe.
On vérifie chaque méthode.
*/
    
// Test de la fonction affiche
    var p3: PaquetProtocol = Paquet(in: .SIMPLIFIEE) 
    print(p3.affiche())

// Test de la fonction mélange
    var p3: PaquetProtocol = Paquet(in: .SIMPLIFIEE) 
    p3.melange()
    print(p3.affiche())
    p3.melange() 
    print(p3.affiche())

// Test de la fonction distribue
    var p3: PaquetProtocol = Paquet(in: .SIMPLIFIEE)
    var joueur: [JoueurProtocol] = [JoueurProtocol](repeating: Joueur(in: "Test"), count: 2)
    p3.distribue(joueur: &joueur)  // on distribue au joueur
    print(joueur[0].plateauJoueur.affiche())  // on regarde le plateau d'un des joueur

    for elt in p3.cartes {   // on vérifie que les cartes sont bien marquées comme posées
    print(elt.estPose)   
    }
    
    print(Paquet.cartesPosees) // on vérifie le nombre de cartes posées

// Test de la fonction pioche
    var p3: PaquetProtocol = Paquet(in: .SIMPLIFIEE)
    var joueur: [JoueurProtocol] = [JoueurProtocol](repeating: Joueur(in: "Test"), count: 2)
    var v = p3.pioche(in: joueur[0]) //on pioche une carte
    print(v.affiche()) // on affiche la carte posée
    print(Paquet.cartesPosees)  // on affiche le nombre de carte posées
    for elt in p3.cartes {
        print(elt.estPose) // on vérifie que la carte est bien marquée comme posée
    }
