struct Joueur: JoueurProtocol {
    static var NombreJoueurCree : Int = 0 
    var nomJoueur: String 
    let numeroJoueur: Int 
    var plateauJoueur: PlateauProtocol  
    var scoreJoueur: Int = 0  
    var choixJoueur: (Int, Int) = (0,0) 
 
    init(in nom: String) {
        Joueur.NombreJoueurCree += 1 
        self.numeroJoueur = Joueur.NombreJoueurCree
        self.nomJoueur = nom 
        self.plateauJoueur = Plateau(in:3) 
    }


}