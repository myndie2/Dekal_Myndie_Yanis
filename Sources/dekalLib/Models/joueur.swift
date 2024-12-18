public struct Joueur: JoueurProtocol {
    static var NombreJoueurCree : Int = 0 //variable propre à joueur indépendante de chaque joueur
    
    public let numeroJoueur: Int // numéro du joueur
    internal var scoreJoueur: Int { return self.plateauJoueur.calculPointPlateau() }  // On associe un score à un joueur

    //temporairement public
    public var choixJoueur: (Int, Int) // Le choix du joueur. Change à chaque tour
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
        self.choixJoueur = (0,0)
    }

    // Méthodes
    
   // La défausse de la partie (quand on choisit une carte de notre plateau, on la met en jeu dans la défausse) 
    public mutating func defausse(in ligne: Int, in colonne: Int) -> Carte {
        /** défausse la carte choisie
        Pré : 0 <= ligne,colonne < self.tableau.count et self.tableau[ligne][colonne] != nil
        résultat: la carte est défaussé **/
        self.choixJoueur = (ligne,colonne)
        self.plateauJoueur.defausseCarte(ligne: ligne, colonne: colonne)
        return self.plateauJoueur.tableau[ligne][colonne]
    } 

    public var affiche: String {
        var str: String
        str = String(repeating: " ", count: plateauJoueur.affiche.count/(2*plateauJoueur.tableau.count+1) / 2 - self.nomJoueur.count / 2)
        str += self.nomJoueur
        str += String(repeating: " ", count: plateauJoueur.affiche.count/(2*plateauJoueur.tableau.count+1) / 2 - self.nomJoueur.count / 2) + "\n"
        str += self.plateauJoueur.affiche
        
        return str
    }

    public mutating func pousse(in choix:Carte,in sens:Sens){
        self.plateauJoueur.pousse(in: choix, in: self.choixJoueur.0, in: self.choixJoueur.1, in: sens)
    }

}

extension Joueur : Comparable{
    public static func < (lhs: Joueur,rhs:Joueur) -> Bool {
        return lhs.scoreJoueur < rhs.scoreJoueur
    } 
    
    public static func == (lhs: Joueur,rhs:Joueur) -> Bool {
        return lhs.scoreJoueur == rhs.scoreJoueur
    }

    public static func > (lhs: Joueur,rhs:Joueur) -> Bool {
        return lhs.scoreJoueur > rhs.scoreJoueur
    }      
}