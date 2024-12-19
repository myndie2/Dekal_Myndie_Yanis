protocol PaquetProtocol{
    var cartes : [Carte] { get } //on constitue le paquet de cartes 
    static var cartesPosees : Int { get set } //nombre de cartes posées
    static var cartesDefaussees : Int {get set } //nombre de cartes défaussés //Post :  < nombre de joueur 
    static var cartesRetournees : Int {get set } // nombre de cartes retournées  

    mutating func melange()  //algorithme de mélange du tableau de carte 
    mutating func distribue(joueur:  inout [Joueur]) //remplissage du plateau de chaque joueur 
    mutating func pioche(in Joueur: Joueur) -> Carte  //fait piocher une carte au joueur
    var affiche:String {get}  //le paquet s’affiche dans l’interface graphique  

    init(in typePartie:TypePartie)
}