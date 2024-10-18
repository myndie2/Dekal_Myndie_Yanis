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

    // Méthodes
    // Le joueur choisi une carte dans la défausse des cartes de la partie      Int correspond au numéro de la carte choisi dans      
    // Pré : 1 < Int < nombre de joueur
    func choisit(in numero: Int, def: inout [CarteProcotol?]) -> CarteProcotol? {
        if numero >= 0 && numero < Joueur.NombreJoueurCree{
            let carte:CarteProcotol? = def[numero] // on prend la valeur dans la défausse.
            if carte != nil {
                def[numero] = nil
            }
            return carte
        }else{return nil}
    }


}