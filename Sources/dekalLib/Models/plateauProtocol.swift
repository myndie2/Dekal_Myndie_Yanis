// Le type Plateau implémente un plateau de jeu sous la forme d'une matrice de cartes, avec des méthodes pour gérer les cartes,
// calculer les points, effectuer des déplacements dans les directions spécifiées

protocol PlateauProtocol{

// ------------------------Fonctions d'accès - propriété--------------------------

    // tableau(p) retourne une matrice représentant l'état du plateau p
    // tableau: Plateau -> [[Carte]]
    // PréCondition : Le plateau est un tableau rempli de cartes
    var tableau : [[Carte]] {set get}

    // calculPointPlateau(p) calcul le nombre total de point sur le plateau p
    // calculPointPlateau: Plateau -> Int
    // PréCondition : le plateau est rempli de cartes
    var calculPointPlateau : Int {get}   

    // estPlein(p) vérifie si le plateau est plein (aucune case défaussée)                            
    // estPlein: Plateau -> Bool
    // précondition : le plateau est un tableau de cartes
    // postcondition : retourne true si toutes les cases sont occupées, false sinon
    var estPlein : Bool {get}

    // affiche(p) affiche le plateau p sous forme d'une chaine
    // affiche: Plateau -> String
    // Précondition : le tableau est initialisé
    var affiche : String {get}  


// ------------------------Fonctions d'accès - requête--------------------------

    // getCarte(p, l, c) récupère la carte située à la ligne l et à la colonne c du plateau p
    // getCarte: Plateau x (Int, Int) -> Carte
    // Précondition : 0 <= ligne < tableau.count
    //                0 <= colonne < tableau.count
    func getCarte(ligne:Int,colonne:Int) -> Carte


// --------------------------Fonction de création--------------------------

    // init(t) crée un plateau avec t pour taille du plateau 
    // init : Int -> Plateau
    // PréCondition : taille >= 2 (le plateau doit être d'au moins 2x2)
    // PostCondition : Le plateau est initialisé avec des cartes vides (numéro = 1)
    init(in taille:Int)  

 
// --------------------------Fonctions de modifications-------------------------

    // defausseCarte(l, c) défausse la carte situé à la ligne l et la colonne c
    // defausseCarte: Int x Int -> Plateau
    // PréCondition : 0 <= ligne < tableau.count 
    //                0 <= colonne < tableau.count
    // PostCondition : La carte à la position spécifiée est défaussée
    mutating func defausseCarte(ligne:Int,colonne:Int)  // defauuse la carte à la ligne ligne et la colonne colonne

    // pousse(ca, l, c, s) déplace la carte c dans le sens s donné (Haut, Bas, Gauche, Droite) à la ligne l et à la colonne c                           
    // pousse: Carte x Int x Int x Sens) -> Plateau
    // PréCondition : 0 <= ligne < tableau.count
    //                0 <= colonne < tableau.count
    //                sens est une direction valide
    // PostCondition : La carte est déplacée selon le sens spécifié (Haut, Bas, Gauche, Droite)
    mutating func pousse(in carte:Carte,in ligne:Int,in colonne:Int,in sens:Sens) -> Self


}