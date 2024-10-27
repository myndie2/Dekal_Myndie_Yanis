/*
Le code ici n'est pas fait pour être executé.
Il s'agit de code déjà executé pour réaliser les tests de chaque fonctions de chaque classe.
On vérifie chaque méthode.
*/
import Testing
@testable import dekalLib

@Test func testCarte() async throws {
    var carte1 = Carte(in: 1)
    var carte2 = Carte(in: 10)

    precondition(carte1.numeroCarte == 1)

    // Test de comparaisons.
    precondition(carte1.comparerCarte(in: carte2) == .INFERIEUR)
    precondition(carte1.comparerCarte(in: carte1) == .EGAL)
    precondition(carte2.comparerCarte(in: carte1) == .SUPERIEUR)

    // Test des variables d'initialisation.
    precondition(carte1.estDefausse == false && carte1.estPose == false && carte1.estDefausse == false)

    // Test de pose.
    precondition(carte1.pose(in: Joueur(in: "TEST")).estPose == true)
    precondition(carte1.pose(in: Joueur(in: "TEST")).estRetourne == false)
    precondition(carte1.appartiensA?.nomJoueur == "TEST")

    // Test de défausse.
    carte1.defausse()
    precondition(carte1.estDefausse == true)
    precondition(carte1.estRetourne == true)
}

