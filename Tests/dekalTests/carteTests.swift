// Test des fonctions de Carte

/*
Le code ici n'est pas fait pour être executé.
Il s'agit de code déjà executé pour réaliser les tests de chaque fonctions de chaque classe.
On vérifie chaque méthode.
*/
import Testing
@testable import dekalLib

var carte1 = Carte(in: 1)
var carte2 = Carte(in: 10)

@Test func testCarteComparaison() async throws {
    // Test de comparaisons.
    precondition((carte1 > carte2) == false)
    precondition((carte1 == carte2) == false)
    precondition((carte2 > carte1) == true)
}

@Test func testCarteInit() async throws {
    // Test des variables d'initialisation.
    precondition(carte1.numeroCarte == 1)
    precondition(carte1.estDefausse == false && carte1.estPose == false && carte1.estDefausse == false)
}

@Test func testCartePose() async throws {
    // Test de pose.
    
    precondition(carte1.pose(in: Joueur(in: "TEST", in: .SIMPLIFIEE)).estPose == true)
    precondition(carte1.pose(in: Joueur(in: "TEST", in: .SIMPLIFIEE)).estRetourne == false)
    precondition(carte1.appartiensA == 2)
}

@Test func testCarteDefausse() async throws {
    // Test de défausse.
    carte1.defausse()
    precondition(carte1.estDefausse == true)
    precondition(carte1.estRetourne == true)
}

@Test func testCarteAffiche() async throws {
    print(carte1.description)
    precondition(String(describing: carte1) == " X ")
    carte1.defausse()
    precondition(String(describing: carte1) == " \(carte1.numeroCarte) ")
}

