protocol JoueurProtocol{
    var nomJoueur : String { set get }  // Nom du joueur
    var numeroJoueur : Int { get } // Numéro qui représente un joueur
    var plateauJoueur : Plateau { get set } // On associe un plateau a un joueur 
    var scoreJoueur : Int { get }  // On associe un score à un joueur   
    var choixJoueur : (Int,Int) { get set }  // Le choix du joueur Change à chaque tour

    //Le joueur donne un numero de ligne et de colonne
    //pour choisir une carte à défausser
    mutating func defausse(in ligne:Int,in colonne:Int) -> Carte
    mutating func pousse(in choix:Carte,in sens:Sens) 

    init(in nom : String,in typePartie : TypePartie) // On crée un joueur et on lui associe un nom      Post : Score = 0, Plateau vide

    var affiche: String {get}
}


