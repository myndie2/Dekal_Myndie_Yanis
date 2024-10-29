/*
Le code ici n'est pas fait pour être executé.
Il s'agit de code déjà executé pour réaliser les tests de chaque fonctions de chaque classe.
On vérifie chaque méthode.
*/
import Testing
@testable import dekalLib

var p3: PaquetProtocol = Paquet(in: .SIMPLIFIEE) 
var joueur: [JoueurProtocol] = [JoueurProtocol](repeating: Joueur(in: "Test", in: .SIMPLIFIEE), count: 2)

// Test de la fonction affiche
@Test func testPaquetAffiche() async throws {
    print(p3.affiche())
}

// Test de la fonction mélange
@Test func testPaquetMelange() async throws {
    p3.melange()   // on mélange une première fois
    print(p3.affiche())
    p3.melange()    // on mélange une seconde fois pour voir si le paquet de carte est mélangé différemment
    print(p3.affiche())
}

// Test de la fonction distribue
@Test func testPaquetDistribue() async throws {
    p3.melange()  // on mélange un paquet de cartes
    print(p3.affiche())
    p3.distribue(joueur: &joueur)  // on distribue au joueur
    print(joueur[0].plateauJoueur.affiche())  // on regarde le plateau d'un des joueur pour vérifier que les premières cartes du paquet mélangé soit celles qui sont mises sur le plateau

    for elt in p3.cartes {   // on vérifie que les cartes sont bien marquées comme posées
    print(elt.estPose)   
    }
    
    print(Paquet.cartesPosees) // on vérifie le nombre de cartes posées
}

// Test de la fonction pioche
@Test func testPaquetPioche() async throws {
    p3.melange()  // on mélange un paquet de cartes
    print(p3.affiche())
    p3.distribue(joueur: &joueur)  // on distribue au joueur
    let v = p3.pioche(in: joueur[0]) //on pioche une carte
    print(v.affiche()) // on affiche la carte posée
    print(Paquet.cartesPosees)  // on vérifie que le nombre de carte posées a augmenté 
    for elt in p3.cartes {
        print(elt.estPose) // on vérifie que la carte est bien marquée comme posée
    }
}
