protocol PlateauProtocol{
    // On constitue une matrice de carte
    // on change swap les cartes entre la défausse et la grille joueur.
    var tableau : [[Carte]] {set get}

    init(in taille:Int)  //crée un plateau vide de taille : taille x taille

    //On récupère une carte dans la matrice en fonction de sa ligne et de sa colonne    
    //Pre :  0 < Int < self.tableau.count 
    func getCarte(ligne:Int,colonne:Int) -> Carte

    mutating func defausseCarte(ligne:Int,colonne:Int)  // defauuse la carte à la ligne ligne et la colonne colonne
    
    func estPlein()->Bool  //Parcours le tableau est vérifie qu'aucune des cases c'est "vide"
    func calculPointPlateau : Int {get}   // revoie le nombre de point qu’un plateau contient.

    // avec la position de du trou carte pousse selon le sens les cartes voisines dans vers cette position. 
    mutating func pousse(in carte:Carte,in ligne:Int,in colonne:Int,in sens:Sens) -> Self
    
    var affiche : String {get}  // Le plateau s’affiche
}