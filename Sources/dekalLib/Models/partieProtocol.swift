// Le type Partie modélise une partie de jeu, en suivant les manches, les joueurs et la défausse
// Il gère la progression du jeu et retourne le nom du joueur gagnant

protocol PartieProtocol {
    
// ------------------------Fonctions d'accès - propriété--------------------------

    // nombreTour(p) retourne le nombre total de tours joués dans la partie p
    // nombreTour : Partie -> Int
    // Précondition: nombreTour >= 0
    var nombreTour : Int {get}

    // nombreManche(p) retourne le nombre total de manches dans la partie p
    // nombreManche : Partie -> Int
    // Précondition: nombreManche >= 1
    var nombreManche : Int {get}

    // nombreTourActuel(p) retourne le numéro du tour actuel dans la partie p
    // nombreTourActuel : Partie -> Int
    // Précondition: nombreTourActuel >= 0
    var nombreTourActuel : Int {get set}

    // nombreMancheActuel(p) retourne le numéro de la manche actuelle dans la partie p
    // nombreMancheActuel : Partie -> Int
    // Précondition: nombreMancheActuel >= 1
    var nombreMancheActuel : Int {get set}

    // joueurs(p) retourne la liste des joueurs dans l'ordre de jeu
    // joueurs : Partie -> [JoueurProtocol]
    // Précondition: joueurs.count >= 2 
    var joueurs : [JoueurProtocol] {get set}

    // defausse(p) retourne la liste des cartes défaussées
    // defausse : Partie -> [CarteProtocol?]
    // Précondition: défausse.count == joueurs.count
    var defausse : [CarteProcotol?] {get set}

    // typePartie(p) retourne le type de la partie (SIMPLIFIEE ou STANDARD)                                                
    // typePartie : Partie -> TypePartie
    // Précondition: TypePartie doit être défini dans les options disponibles
    static var typePartie : TypePartie  {get}


// --------------------------Fonction de création--------------------------

    // init(n, t) crée une nouvelle partie avec n joueurs et un type de partie t
    // init : Int x TypePartie -> Partie 
    // Précondition: nombreJoueur >= 2
    //                typePartie doit être une valeur valide de TypePartie
    // PostCondition : nombreManche == 1
    //                 nombreMancheActuel == 1
    //                 nombreTour == 0
    //                 nombreTourActuel == 0
    //                 joueurs est initialisé avec une liste vide
    //                 defausse est initialisé avec une liste de nil, de taille nombreJoueur
    init(nombreJoueur:Int,typePartie:TypePartie) 


// --------------------------Fonctions de modifications--------------------------

    // manche(p) passe à la manche suivante dans la partie p
    // manche : Partie -> Partie
    // précondition: Une manche précédente doit être terminée
    // postCondition: nombreMancheActuel est incrémenté de 1
    //                nombreTourActuel est réinitialisé à 0
    mutating func manche()

    // resultat(p) retourne le joueur gagnant de la partie p
    // resultat : Partie -> JoueurProtocol
    // précondition: tous les joueurs doivent avoir un score calculable
    // postCondition:renvoie le joueur ayant le score minimum
    //               si plusieurs joueurs sont à égalité avec le score minimum, retourne l'un d'entre eux
    func resultat() -> JoueurProtocol





// Temporaire


    mutating func tour()                                                                               
    // au tour 1 on trie les cartes dans l'odre croissant puis on parcourant la liste de carte on obtient l'ordre de jeu.
    // si deux cartes sont identiques les deux joueur pioche une carte.
    // si le tour se fini on actualise le nombre de tour actuel.
                                            
    func affiche() -> String
    // un cadre avec en haut le type de la partie le nombre de manche et le nombre de tour
    // a gauche du cadre on à le joueur 1. au milieu la défausse et à droite le joueur 2.
}
