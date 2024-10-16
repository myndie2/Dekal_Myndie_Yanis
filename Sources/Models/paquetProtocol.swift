protocol PaquetProtocol{
    var cartes : [CarteProcotol] { get } //on constitue le paquet de cartes 
    static var cartesPosees : Int { get set } //nombre de cartes posées
    static var cartesDefaussees : Int {get set } //nombre de cartes défaussés //Post :  < nombre de joueur 
    static var cartesRetournees : Int {get set } // nombre de cartes retournées  

    mutating func melange()  //algorithme de mélange du tableau de carte 
    mutating func distribue(joueur:  inout [JoueurProtocol]) //remplissage du plateau de chaque joueur 
    mutating func pioche(in Joueur: JoueurProtocol) -> CarteProcotol  //fait piocher une carte au joueur
    func affiche()->String  //le paquet s’affiche dans l’interface graphique  

    init(in typePartie:TypePartie)
}