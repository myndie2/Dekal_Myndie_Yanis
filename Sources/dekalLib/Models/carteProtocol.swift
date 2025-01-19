// Ce type représente une carte associée à un numéro unique compris entre 1 et 10
// tout en gérant ces différents états (posé, retourné, defaussé) ainsi que son association éventuelle à un joueur

protocol CarteProcotol{

// ------------------------Fonctions d'accès - propriété--------------------------

    // numeroCarte(c) retourne le numero de la carte c                                                                            
    // numéroCarte : Carte -> Int
    // Précondition: c doit etre une carte valide
    //               1 < numéroCarte(c) < 10
    var numeroCarte : Int {get}  

    // estPose(c) indique si la carte c est posée
    // estPose : Carte -> Bool
    // Précondition: estPose == false à l'initialisation
    // PostCondition: après l'appel à pose(), estPose == true
    var estPose : Bool {get set}  

    // estRetourne(c) indique si la carte c est retournée
    // estRetourne : Carte -> Bool
    // Précondition: estRetourne == false à l'initialisation
    // PostCondition: après l'appel à defausse(), estRetourne == true
    var estRetourne : Bool {get set} 

    // estDefausse(c) indique si la carte c est defaussee
    // estdéfausse : Carte -> Bool
    // Précondition: estDefausse == false à l'initialisation
    // PostCondition: après l'appel à defausse(), estDefausse == true
    var estDefausse :  Bool {get set}   

    // appartiensA(c) retourne le numéro du joueur à qui appartient la carte c
    // appartiensA : Carte -> Joueur?
    // Précondition: peut etre nil si la carte n'est pas associée à un joueur
    // PostCondition: après l'appel à pose(), on stocke le numéro du joueur associé
    var appartiensA : Int? {get set} 

    // affiche(c) retourne une chaine représentant l'état de la carte c
    // affiche: Carte -> String 
    var affiche : String {get}   


// --------------------------Fonction de création--------------------------

    // init(n) crée une carte associée au numéro n
    // init : Int -> Carte 
    // Précondition :  1 <= n <= 10    
    // PostCondition : numeroCarte est initialisé à la valeur donnée
    //                 estPose == false
    //                 estRetourne == false
    //                 estDefausse == false 
    init(in Numero_carte : Int) 


// --------------------------Fonctions de modifications--------------------------

    // pose(c, j) associe la carte c au joueur j
    // pose :  Carte x Joueur -> Carte
    // PréCondition: c doit etre une carte valide
    //               joueur peut etre nil
    // PostCondition: quand la carte est posée, appartiensA(c) = j
    mutating func pose(in joueur : Joueur?) -> Self  

    // defausse(c) défausse la carte c
    // defausse : Carte -> Carte
    // Précondition : estPose == true
    // PostCondition: estDefausse == true
    //                estRetourne == true
    //                incrémente Paquet.cartesDefaussees et Paquet.cartesRetournees de 1
    mutating func defausse() -> Self

}