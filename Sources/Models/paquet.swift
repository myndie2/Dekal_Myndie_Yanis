struct Paquet : PaquetProtocol{
    var cartes : [CarteProcotol] 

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
            case .COMPLETE:
                cartes = [Carte](repeating: Carte(in: 1), count: 100)
                for i : Int in 1..<cartes.count {
                    self.cartes[i] = Carte(in: i%10+1)
                }
            case .AMELIOREE:
                cartes = [Carte](repeating: Carte(in: 1), count: 100)
                for i : Int in 1..<cartes.count {
                    self.cartes[i] = Carte(in: i%10+1)
                }

        }
    }

    mutating func melange() {  // algorithme de mélange du paquet de cartes
        var carteMelangees: [any CarteProcotol] = cartes  
        for i: Int in 0..<carteMelangees.count { 
            // Cette ligne génére une valeur aléatoire entre 0 et carteMelangees.count - i
            let randomInt: Int = Int.random(in: 0..<(carteMelangees.count - i))
            let j: Int = randomInt
            // On échange les éléments aux indices i et j  
            let variable: any CarteProcotol = carteMelangees[i] 
            carteMelangees[i] = carteMelangees[j] 
            carteMelangees[j] = variable

        } 
        cartes = carteMelangees 
    }

    mutating func distribue( joueur:  inout [JoueurProtocol])  { // Remplissage du plateau de chaque joueur.  Met les cartes restantes dans CartesRestantes.
        var indexCarte: Int = 0
        for i in 0..<joueur.count {  
            for ligne in 0..<joueur[i].plateauJoueur.tableau.count {  
                for colonne: Int in 0..<joueur[i].plateauJoueur.tableau.count { 
                    joueur[i].plateauJoueur.tableau[ligne][colonne] = cartes[indexCarte].pose(in: joueur[i])  
                    indexCarte = indexCarte + 1
                }
            }
        }
    }

    mutating func pioche(in Joueur: JoueurProtocol) -> CarteProcotol { // Fait piocher une carte au joueur   Recrée un tableau de taille différente avec la carte piochée en moins. 
            let j: Int = Paquet.cartesPosees 
            if j < cartes.count {
                cartes[j] = cartes[j].pose(in: Joueur)
            }
        return cartes[j]
        }


     func affiche() -> String { // affiche une carte du paquet de cartes 
        var string : String = ""
        for i in 0..<self.cartes.count{
                string += String(self.cartes[i].affiche())
            }
            string += "\n"
        return string
    }
}

