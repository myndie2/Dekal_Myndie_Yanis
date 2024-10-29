/* 
Le code ici n'est pas fait pour être executé. 
Il s'agit de code déja exécuté pour réaliser les tests de chaque fonctions de chaque classe. 
On vérifie chaque méthode. 
*/ 
import Testing
@testable import dekalLib

var p : PlateauProtocol = Plateau(in:4)
var J1:JoueurProtocol = Joueur(in:"ok", in: .SIMPLIFIEE)
 
// Test de la fonction defausse 
@Test func testJoueurDefausse() async throws {
    J1.plateauJoueur = p // Associer le plateau au joueur
    let carte : CarteProcotol = Carte(in: 3)
    J1.plateauJoueur.tableau[0][0] = carte // Placer une carte dans le plateau du joueur
    
    // Appel de la méthode `defausse` pour retirer la carte de [0,0]
    let carteDefaussee: any CarteProcotol = J1.defausse(in: 0, in: 0)
    
    // Vérifications
    precondition(carteDefaussee.numeroCarte == 3)
    precondition(carte.estDefausse == true)
}

// Test de la fonction choisit 
@Test func testJoueurchoisit() async throws {
    var defausse: [CarteProcotol?] = [Carte(in: 1), Carte(in: 2), nil] // Initialisation d'une défausse avec deux cartes
    
    // Test : Choisir une carte de la défausse (index = 0)
    if let carteChoisie: any CarteProcotol = J1.choisit(in: 0, def: &defausse) {
        precondition(carteChoisie.numeroCarte == 1)
        precondition(defausse[0] == nil)
    } else {
        print("Erreur : Aucune carte n'a été choisie")
    }
}

@Test func testJoueurInit() async throws {
    // Initialisation d'un joueur en mode SIMPLIFIEE
    let joueur : Joueur = Joueur(in: "Bob", in: .SIMPLIFIEE)
    
    // Vérifications pour le joueur 
    precondition(joueur.nomJoueur == "Bob")
    precondition(joueur.numeroJoueur == 1)
    precondition(joueur.scoreJoueur == 0)
    precondition(joueur.plateauJoueur.tableau.count == 3)
}