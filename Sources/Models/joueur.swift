struct Joueur: JoueurProtocol {
    static var NombreJoueurCree : Int = 0 
    var nomJoueur: String 
    let numeroJoueur: Int 
    var plateauJoueur: PlateauProtocol  
    var scoreJoueur: Int = 0  
    var choixJoueur: (Int, Int) = (0,0) 

}