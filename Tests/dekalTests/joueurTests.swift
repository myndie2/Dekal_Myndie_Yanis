// Test des fonctions de Joueur

/* 
Le code ici n'est pas fait pour être executé. 
Il s'agit de code déja exécuté pour réaliser les tests de chaque fonctions de chaque classe. 
On vérifie chaque méthode. 
*/ 
import Testing
@testable import dekalLib

var p : Plateau = Plateau(in:4)
var J1:Joueur = Joueur(in:"ok", in: .SIMPLIFIEE)
 
// Test de la fonction defausse 
@Test func testJoueurDefausse() async throws {
    J1.plateauJoueur = p // Associer le plateau au joueur
    let carte : Carte = Carte(in: 3)
    J1.plateauJoueur.setCarte(ligne: 0, colonne: 0, carte: carte) // Placer une carte dans le plateau du joueur
    
    
    // Appel de la méthode `defausse` pour retirer la carte de [0,0]
    let carteDefaussee: Carte = J1.defausse(in: 0, in: 0)
    print("Carte défausée : \(carteDefaussee.numeroCarte)")
    print("Carte est défausse : \(carte.estDefausse)")
    
    // Vérifications
    precondition(carteDefaussee.numeroCarte == 3)
    precondition(J1.plateauJoueur.getCarte(ligne: 0, colonne: 0).estDefausse == true)
}

// Test de la fonction choisit 
@Test func testJoueurchoisit() async throws {
    var defausse: [Carte?] = [Carte(in: 1), Carte(in: 2), nil] // Initialisation d'une défausse avec deux cartes
    
    // Test : Choisir une carte de la défausse (index = 0)
    let carteChoisie: Carte = J1.plateauJoueur.getCarte(ligne: 0, colonne: 0)
    defausse[0]=nil

    precondition(carteChoisie.numeroCarte == 1)
    precondition(defausse[0] == nil)
}

// Test de init
@Test func testJoueurInit() async throws {
    // Initialisation d'un joueur en mode SIMPLIFIEE
    let joueur : Joueur = Joueur(in: "Bob", in: .SIMPLIFIEE)
    
    // Vérifications pour le joueur 
    precondition(joueur.nomJoueur == "Bob")
    precondition(joueur.numeroJoueur == 1)
    precondition(joueur.scoreJoueur == 0)
    precondition(joueur.plateauJoueur.taille == 3)
}

// Test de la fonction affiche
@Test func testJoueurAffiche() async throws {
    // Création d'un plateau avec une taille et des cartes fictives
    p.setCarte(ligne: 0, colonne: 0, carte: Carte(in: 1))
    p.setCarte(ligne: 0, colonne: 1, carte: Carte(in: 1))
    p.setCarte(ligne: 0, colonne: 2, carte: Carte(in: 1))
    p.setCarte(ligne: 0, colonne: 3, carte: Carte(in: 1))
    
    // Initialisation d'un joueur et association du plateau 
    var joueur : Joueur = Joueur(in: "Sophie", in: .SIMPLIFIEE)
    joueur.plateauJoueur = p
    
    // Appel de la fonction `affiche` pour vérifier l'affichage
    let affichage: String = joueur.description
    
    // Vérifications
    precondition(affichage.contains("Sophie"))
}
