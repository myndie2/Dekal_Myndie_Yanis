struct Joueur: JoueurProtocol {
    static var NombreJoueurCree : Int = 0 //variable propre à joueur indépendante de chaque joueur
    var nomJoueur: String // nom du joueur
    let numeroJoueur: Int // numéro du joueur
    var plateauJoueur: PlateauProtocol  // On associe un plateau a un joueur
    var scoreJoueur: Int = 0  // On associe un score à un joueur Pré : initialisé à 0
    var choixJoueur: (Int, Int) = (0,0) // Le choix du joueur. Change à chaque tour
 

    // Initialisateur
    // On crée un joueur et on lui associe un nom     Post : Score = 0, Plateau vide
    init(in nom: String) {
        Joueur.NombreJoueurCree += 1 
        self.numeroJoueur = Joueur.NombreJoueurCree
        self.nomJoueur = nom 
        self.plateauJoueur = Plateau(in:3) 
    }


}