protocol JoueurProtocol{
    var nomJoueur : String { set get } 
    var numeroJoueur : Int { get } 
    var plateauJoueur : PlateauProtocol { get set } 
    var scoreJoueur : Int { get set } 
    var choixJoueur : (Int,Int) { get set }

    func choisit(in numero : Int,def: inout [CarteProcotol?]) -> CarteProcotol?
    func defausse(in ligne:Int,in colonne:Int) -> CarteProcotol

    init(in nom : String)      
}


