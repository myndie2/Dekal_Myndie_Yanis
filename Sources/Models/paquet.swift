struct Paquet : PaquetProtocol{
    internal var cartes : [CarteProcotol] 

    static var cartesPosees : Int = 0  
    static var cartesDefaussees : Int = 0 
    static var cartesRetournees : Int = 0


    init(in typePartie: TypePartie) { 
        switch typePartie {
        case .SIMPLIFIEE: 
            cartes = [Carte](repeating: Carte(in: 1), count: 30)
            for i : Int in 1..<cartes.count {
                self.cartes[i] = Carte(in: i%10+1)
            }
        case .STANDARD: 
            cartes = [Carte](repeating: Carte(in: 1), count: 60)
            for i : Int in 1..<cartes.count {
                self.cartes[i] = Carte(in: i%10+1)
            }
        }
    }

}