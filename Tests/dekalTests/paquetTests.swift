// Test des fonctions de Paquet

/*
Le code ici n'est pas fait pour être executé.
Il s'agit de code déjà executé pour réaliser les tests de chaque fonctions de chaque classe.
On vérifie chaque méthode.
*/
import Testing
@testable import dekalLib

var p3: Paquet = Paquet(in: .SIMPLIFIEE) 
var joueur: [Joueur] = [Joueur](repeating: Joueur(in: "Test", in: .SIMPLIFIEE), count: 2)

// Test de la fonction affiche
@Test func testPaquetAffiche() async throws {
    print(p3)
}

// Test de la fonction mélange
@Test func testPaquetMelange() async throws {
    p3.melange()   // on mélange une première fois
    print(p3)
    p3.melange()    // on mélange une seconde fois pour voir si le paquet de carte est mélangé différemment
    print(p3)
}

// Test de la fonction distribue
@Test func testPaquetDistribue() async throws {
    p3.melange()  // on mélange un paquet de cartes
    print(p3)
    p3.distribue(joueur: &joueur)  // on distribue au joueur
    print(joueur[0].plateauJoueur)  // on regarde le plateau d'un des joueur pour vérifier que les premières cartes du paquet mélangé soit celles qui sont mises sur le plateau

    
    print(Paquet.cartesPosees) // on vérifie le nombre de cartes posées
}

// Test de la fonction pioche
@Test func testPaquetPioche() async throws {
    p3.melange()  // on mélange un paquet de cartes
    print(p3)
    p3.distribue(joueur: &joueur)  // on distribue au joueur
    let v = p3.pioche(in: joueur[0]) //on pioche une carte
    print(v) // on affiche la carte posée
    print(Paquet.cartesPosees)  // on vérifie que le nombre de carte posées a augmenté 
}
