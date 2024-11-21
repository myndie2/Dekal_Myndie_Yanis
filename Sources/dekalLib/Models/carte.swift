struct Carte: CarteProcotol{
    let numeroCarte: Int //Post :  1 < NuméroCarte(c) < 10
    
    var estPose : Bool = false  // Indique si la carte est en jeu Pré : Initialisé False
    var estRetourne : Bool = false  // Indique si la carte est retournée ou non  Pré : Initialisé False
    var estDefausse :  Bool = false // Indique si la carte est défaussé Pré : init false 

    var appartiensA: JoueurProtocol? = nil  //Donne le numéro du joueur à qui appartient la carte.  Peut changer

    // Initialisateur
    // La carte est reliée à un numéro qui lui est associé   Pré :  1 < Int < 10    Post : EstPosé et EstRetourné sont Faux par défaut
    init(in Numero_carte: Int) {
        precondition(Numero_carte >= 1 && Numero_carte <= 10, "Le numéro de la carte doit être entre 1 et 10.")
        self.numeroCarte = Numero_carte
    }

    
    mutating func pose(in joueur: JoueurProtocol?) -> Self {
        // Fonction pour poser la carte
        // on associe le joueur à la carte ou elle est posée Une carte dans la défausse est considérée comme posée.
        self.appartiensA = joueur
        if self.estPose { // si la carte est déjà posé on ne l'ajoute pas aux cartes posées.
             Paquet.cartesPosees += 1
        }
        self.estPose = true
        return self
    }

    // ajoute 1 au nombre de carte défaussé et au nombre de carte retourné. 
    // Pré : doit être posée et ne peut pas être retourné
    mutating func defausse() {
        self.estDefausse = true
        self.estRetourne = true
        Paquet.cartesDefaussees += 1
        Paquet.cartesRetournees += 1
    }

    // Fonction pour afficher la carte
    func affiche() -> String {
        if self.estRetourne {
            return " \(numeroCarte) "
        }else if self.estDefausse{
            return "   "
        }else{
            return " X "
        }
        
    }    

    // Fonction pour comparer deux cartes
    func comparerCarte(in carte: CarteProcotol) -> Comparaison {
        if self.numeroCarte < carte.numeroCarte {
            return .INFERIEUR //la carte en paramèrtre à une valeur inférieure.
        } else if self.numeroCarte > carte.numeroCarte {
            return .SUPERIEUR //la carte en paramèrtre à une valeur supérieure.
        } else {
            return .EGAL //les valeurs des deux cartes sont égales.
        }
    }
}

