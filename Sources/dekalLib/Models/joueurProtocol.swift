// Le type Joueur représente un participant à une partie de jeu, celui-ci est doté d'un identifiant unique,
// d'un plateau personnel, d'un nom, d'un score ainsi que de fonctionnalités pour suivre et gérer ses actions pendant le jeu

protocol JoueurProtocol{

// ------------------------Fonctions d'accès - propriété--------------------------

    // nomJoueur(j) retourne le nom du joueur j
    // nomJoueur : Joueur -> String
    // Précondition: Doit être une chaîne valide
    var nomJoueur : String { set get } 

    // numeroJoueur(j) retourne le numéro associé au joueur j
    // numeroJoueur : Joueur -> Int
    // Précondition: Généré automatiquement et unique pour chaque joueur
    var numeroJoueur : Int { get } 

    // plateauJoueur(j) retourne le plateau associé au joueur j
    // plateauJoueur : Joueur -> Plateau
    // Précondition: Initialisé en fonction du type de partie
    var plateauJoueur : Plateau { get set } 

    // scoreJoueur(j) retourne le score du joueur j
    // scoreJoueur : Joueur -> Int
    // Précondition: calculé en fonction des points sur le plateau
    var scoreJoueur : Int { get }  

    // choixJoueur(j) retourne le choix du joueur j
    // choixJoueur : Joueur -> (Int, Int)
    var choixJoueur : (Int,Int) { get set } 

    // affiche(j) affiche une représentation textuelle du joueur j
    // affiche : Joueur -> String
    var affiche: String {get}


// --------------------------Fonction de création--------------------------

    // init(n, t) crée un joueur avec un nom n et un plateau en fonction du type de partie t
    // init : String x TypePartie -> Joueur
    // PostCondition: Le joueur est initialisé avec un plateau vide 
    init(in nom : String,in typePartie : TypePartie) 


// --------------------------Fonctions de modifications--------------------------

    // defausse(j, l, c) défausse la carte située aux indices (l, c) du plateau du joueur j. l = ligne, c = colonne                         
    // defausse : Joueur x Int x Int -> Carte 
    // Précondition: 0 <= l, c < plateauJoueur.tableau.count
    //               La carte à défausser doit exister
    mutating func defausse(in ligne:Int,in colonne:Int) -> Carte

    // pousse(j, c, s) pousse une carte c dans le sens s sur le plateau du joueur j
    // pousse : Joueur x Carte x Sens -> Joueur
    mutating func pousse(in choix:Carte,in sens:Sens) 

}


