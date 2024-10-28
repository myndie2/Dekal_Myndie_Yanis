protocol JoueurProtocol{
    var nomJoueur : String { set get }  // Nom du joueur
    var numeroJoueur : Int { get } // Numéro qui représente un joueur
    var plateauJoueur : PlateauProtocol { get set } // On associe un plateau a un joueur 
    var scoreJoueur : Int { get set }  // On associe un score à un joueur    Pré : initialisé à 0 
    var choixJoueur : (Int,Int) { get set }  // Le choix du joueur Change à chaque tour

    //Le joueur choisi une carte dans la défausse 
    // 1 < numero < nombre de joueur
    func choisit(in numero : Int,def: inout [CarteProcotol?]) -> CarteProcotol?

    //Le joueur donne un numero de ligne et de colonne
    //pour choisir une carte à défausser
    mutating func defausse(in ligne:Int,in colonne:Int) -> CarteProcotol

    init(in nom : String,in typePartie : TypePartie) // On crée un joueur et on lui associe un nom      Post : Score = 0, Plateau vide

    func affiche() -> String
}


