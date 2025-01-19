// Le type Paquet représente un ensemble de cartes dans une partie de jeu
// Il gère sa création, son mélange, la distribution et la pioche 

protocol PaquetProtocol{

// ------------------------Fonctions d'accès - propriété--------------------------

    // cartes(p) représente le paquet de cartes
    // cartes : Paquet -> [Carte]
    // PréCondition : le paquet p doit être valide et contenir des cartes
    var cartes : [Carte] { get } 

    // cartesPosees(p) retourne le nombre de cartes posées
    // cartesPosees : Paquet -> Int
    // PréCondition : le paquet p est préalablement initialisé
    static var cartesPosees : Int { get set } 

    // cartesDefaussees(p) retourne le nombre de cartes défaussées
    // cartesDefaussees : Paquet -> Int
    // PréCondition : le paquet p est initialisé 
    static var cartesDefaussees : Int {get set }  

    // cartesRetournees(p) retourne le nombre de cartes retournées
    // cartesRetournees : Paquet -> Int
    // PréCondition : le paquet p est initialisé 
    static var cartesRetournees : Int {get set } 

    // affiche(p) retourne une chaîne représentant l'état actuel des cartes dans le paquet
    // affiche : Paquet -> String
    // PréCondition : le paquet p est initialisé
    var affiche:String {get} 


// --------------------------Fonction de création--------------------------

    // init(typePartie) crée un paquet de cartes basé sur le type de partie
    // init : TypePartie -> Paquet
    // PréCondition : typePartie doit être un des cas valides de TypePartie
    // PostCondition : le paquet est initialisé avec le nombre correct de cartes pour le type de partie donné
    init(in typePartie:TypePartie)


// --------------------------Fonctions de modifications--------------------------

    // melange(p) mélange les cartes du paquet p aléatoirement
    // melange : Paquet -> Paquet
    // PréCondition : le paquet p doit être initialisé et contenir des cartes
    mutating func melange()  

    // distribue(p, joueur) distribue les cartes du paquet p aux joueurs
    // distribue : Paquet x [Joueur] -> Paquet
    // PréCondition : le paquet p contient des cartes et les joueurs sont prêts à recevoir les cartes
    // PostCondition : le nombre de carte et les cartes dans le paquet est mis à jour
    mutating func distribue(joueur:  inout [Joueur]) 

    // pioche(p, joueur) fait piocher une carte du paquet p au joueur
    // pioche : Paquet x Joueur -> Carte
    // PréCondition : le paquet p contient des cartes et le joueur est prêt à en piocher une
    // PostCondition : une carte est retirée du paquet, donnée au joueur, et le paquet est modifié
    mutating func pioche(in Joueur: Joueur) -> Carte  

}