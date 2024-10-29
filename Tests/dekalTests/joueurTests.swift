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


