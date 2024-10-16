struct Paquet : PaquetProtocol{
    internal var cartes : [CarteProcotol] 

    static var cartesPosees : Int = 0  
    static var cartesDefaussees : Int = 0 
    static var cartesRetournees : Int = 0

}