struct Paquet : PaquetProtocol{
    internal var cartes : [CarteProcotol] 

    static var cartesPosees : Int = 0  //nombre de cartes posées 
    static var cartesDefaussees : Int = 0  //nombre de cartes défaussés //Post :  < nombre de joueur 
    static var cartesRetournees : Int = 0 // nombre de cartes retournées 


    init(in typePartie: TypePartie) {  // crée un paquet de cartes avec le bon nombre d'exemplaires des cartes numérotées de 1 à 10 selon le type de la partie
        switch typePartie {
        case .SIMPLIFIEE: // la partie simplifiée se joue sur un plateau 3x3
            cartes = [Carte](repeating: Carte(in: 1), count: 30)
            for i : Int in 1..<cartes.count {
                self.cartes[i] = Carte(in: i%10+1)
            }
        case .STANDARD: //la partie strandard se joue sur un plateau 4x4
            cartes = [Carte](repeating: Carte(in: 1), count: 60)
            for i : Int in 1..<cartes.count {
                self.cartes[i] = Carte(in: i%10+1)
            }
        }
    }

}