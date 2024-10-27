protocol CarteProcotol{

    var numeroCarte : Int {get}   //Numéro de la carte. 1 < NuméroCarte(c) < 10. Ne peut pas être changé.

    var estPose : Bool {get set}  // Indique si la carte est posée. Pré : Initialisé False.
    var estRetourne : Bool {get set} // Indique si la carte est retournée ou non. Pré : Initialisé False. 
    var estDefausse :  Bool {get set} // Indique si la carte est défaussé. Pré : initialisé false 

    var appartiensA : JoueurProtocol? {get set}  //le numéro joueur à qui appartient la carte. Peut changer et être nul. Pré : nil

    // La carte est reliée à un numéro qui lui est associé   
    //Pré :  1 <= Int <= 10    
    //Post : EstPosé et EstRetourné sont Faux par défaut
    init(in Numero_carte : Int) 

    // on associe le joueur à la carte ou elle est posée une carte dans la défausse n’est pas considérée comme posée.
    mutating func pose(in joueur : JoueurProtocol?) -> Self  

    //Defausse la carte, change son état.
    //Pré : La carte doit être posée.
    //Résultat : ajoute 1 au nombre de carte défaussé.
    mutating func defausse()

    func affiche() -> String      // affiche la carte

    //Renvoie supérieur inférieur ou égal selon la valeur de la carte par rappoprt à celle passée en paramètre 
    func comparerCarte(in carte: CarteProcotol) -> Comparaison
}