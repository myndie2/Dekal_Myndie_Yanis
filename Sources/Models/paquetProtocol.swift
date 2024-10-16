protocol PaquetProtocol{
    var cartes : [CarteProcotol] { get }
    static var cartesPosees : Int { get set } 
    static var cartesDefaussees : Int {get set }
    static var cartesRetournees : Int {get set }

    mutating func melange()  
    mutating func distribue(joueur:  inout [JoueurProtocol]) 
    mutating func pioche(in Joueur: JoueurProtocol) -> CarteProcotol   
    func affiche()->String  

    init(in typePartie:TypePartie)
}