// Ce type représente une carte associée à un numéro unique compris entre 1 et 10
// tout en gérant ces différents états (posé, retourné, defaussé) ainsi que son association éventuelle à un joueur

public struct Carte: CarteProcotol,CustomStringConvertible{


// ------------------------Fonctions d'accès - propriété--------------------------

    // numeroCarte(c) retourne le numero de la carte c                                                                            
    // numéroCarte : Carte -> Int
    // Précondition: c doit etre une carte valide
    //               1 < numéroCarte(c) < 10
    let numeroCarte: Int 

    // estPose(c) indique si la carte c est posée
    // estPose : Carte -> Bool
    // Précondition: estPose == false à l'initialisation
    // PostCondition: après l'appel à pose(), estPose == true
    var estPose : Bool = false  

    // estRetourne(c) indique si la carte c est retournée
    // estRetourne : Carte -> Bool
    // Précondition: estRetourne == false à l'initialisation
    // PostCondition: après l'appel à defausse(), estRetourne == true
    var estRetourne : Bool = false 

    // estDefausse(c) indique si la carte c est defaussee
    // estdéfausse : Carte -> Bool
    // Précondition: estDefausse == false à l'initialisation
    // PostCondition: après l'appel à defausse(), estDefausse == true
    var estDefausse :  Bool = false 

    // appartiensA(c) retourne le numéro du joueur à qui appartient la carte c
    // appartiensA : Carte -> Joueur?
    // Précondition: peut etre nil si la carte n'est pas associée à un joueur
    // PostCondition: après l'appel à pose(), on stocke le numéro du joueur associé
    public var appartiensA: Int? = nil
        
    // affiche(c) retourne une chaine représentant l'état de la carte c
    // affiche: Carte -> String
    public var description:String {
        // si estRetourne = true, affiche le numéro de la carte
        if self.estRetourne {
            return " \(numeroCarte) "
        // si estDefausse = true, affiche une chaîne vide
        }else if self.estDefausse{
            return "   "
        // affiche "X" pour une carte face cachée
        }else{
            return " X "
        } 
    } 

 // ----------------------------Fonction de création------------------------------

    // init(n) crée une carte associée au numéro n
    // init : Int -> Carte 
    // Précondition :  1 <= n <= 10    
    // PostCondition : numeroCarte est initialisé à la valeur donnée
    //                 estPose == false
    //                 estRetourne == false
    //                 estDefausse == false
    public init(in Numero_carte: Int) {
        precondition(Numero_carte >= 1 && Numero_carte <= 10, "Le numéro de la carte doit être entre 1 et 10.")
        self.numeroCarte = Numero_carte
    }


// --------------------------Fonctions de modifications--------------------------

    // pose(c, j) associe la carte c au joueur j
    // pose :  Carte x Joueur -> Carte
    // PréCondition: c doit etre une carte valide
    //               joueur peut etre nil
    // PostCondition: quand la carte est posée, appartiensA(c) = j
    public mutating func pose(in joueur: Joueur?) -> Self {
        // on associe la carte au joueur
        self.appartiensA = joueur?.numeroJoueur
        // si la carte est déjà posée, on ne l'ajoute pas aux cartes posées
        if self.estPose { 
             Paquet.cartesPosees += 1
        }
        // on marque la carte comme posée
        self.estPose = true
        return self
    }

    // defausse(c) défausse la carte c
    // defausse : Carte -> Carte
    // Précondition : estPose == true
    // PostCondition: estDefausse == true
    //                estRetourne == true
    //                incrémente Paquet.cartesDefaussees et Paquet.cartesRetournees de 1
    public mutating func defausse() {
        self.estDefausse = true
        self.estRetourne = true
        Paquet.cartesDefaussees += 1
        Paquet.cartesRetournees += 1
    }   

}

// ---------------------------------Extension---------------------------------

// Fonctions pour comparer deux cartes en fonction de leur numéros
// override du protocol Comparable.
extension Carte : Comparable {
    // compare si une carte est strictement inférieure à une autre
    public static func < (lhs: Carte,rhs:Carte) -> Bool {
        return lhs.numeroCarte < rhs.numeroCarte
    } 

    // vérifie si deux cartes ont le même numéro
    public static func == (lhs:Carte,rhs:Carte) -> Bool {
        return lhs.numeroCarte == rhs.numeroCarte 
    }

    // Compare si une carte est strictement supérieure à une autre
    public static func > (lhs:Carte,rhs:Carte) -> Bool {
        return lhs.numeroCarte > rhs.numeroCarte
    }    
}
