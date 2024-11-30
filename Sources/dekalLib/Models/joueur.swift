public struct Joueur: JoueurProtocol {
    static var NombreJoueurCree : Int = 0 //variable propre à joueur indépendante de chaque joueur
    
    let numeroJoueur: Int // numéro du joueur
    var scoreJoueur: Int = 0  // On associe un score à un joueur Pré : initialisé à 0

    //temporairement public
    public var choixJoueur: (Int, Int) = (0,0) // Le choix du joueur. Change à chaque tour
    public var plateauJoueur: Plateau  // On associe un plateau a un joueur
    public var nomJoueur: String // nom du joueur

    // Initialisateur
    // On crée un joueur et on lui associe un nom     Post : Score = 0, Plateau vide
    public init(in nom: String,in typePartie:TypePartie) {
        Joueur.NombreJoueurCree += 1 
        self.numeroJoueur = Joueur.NombreJoueurCree
        self.nomJoueur = nom 
        switch typePartie{
            case .SIMPLIFIEE:
                self.plateauJoueur = Plateau(in:3) 
            case .STANDARD,.COMPLETE,.AMELIOREE:
                self.plateauJoueur = Plateau(in:4)
        }
        
    }

    // Méthodes
    // Le joueur choisi une carte dans la défausse des cartes de la partie      Int correspond au numéro de la carte choisi dans      
    // Pré : 1 < Int < nombre de joueur
    public func choisit(in numero: Int, def: inout [Carte?]) -> Carte? {
        if numero >= 0 && numero < Joueur.NombreJoueurCree{
            let carte:Carte? = def[numero] // on prend la valeur dans la défausse.
            if carte != nil {
                def[numero] = nil
            }
            return carte
        }else{return nil}
    }
    
   // La défausse de la partie (quand on choisit une carte de notre plateau, on la met en jeu dans la défausse) 
    public mutating func defausse(in ligne: Int, in colonne: Int) -> Carte {
        // défausse la carte choisie
        // Pré : 0 <= ligne,colonne < self.tableau.count et self.tableau[ligne][colonne] != nil
        // résultat: la carte défaussé
        self.plateauJoueur.tableau[ligne][colonne].defausse()
        return self.plateauJoueur.tableau[ligne][colonne]
    } 

    public func affiche() -> String {
        var str: String
        str = String(repeating: " ", count: plateauJoueur.affiche().count/(2*plateauJoueur.tableau.count+1) / 2 - self.nomJoueur.count / 2)
        str += self.nomJoueur
        str += String(repeating: " ", count: plateauJoueur.affiche().count/(2*plateauJoueur.tableau.count+1) / 2 - self.nomJoueur.count / 2) + "\n"
        str += self.plateauJoueur.affiche()
        
        return str
    }

}