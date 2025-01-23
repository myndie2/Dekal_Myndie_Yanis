// Le type Plateau implémente un plateau de jeu sous la forme d'une matrice de cartes, avec des méthodes pour gérer les cartes,
// calculer les points, effectuer des déplacements dans les directions spécifiées

public struct Plateau : CustomStringConvertible,PlateauProtocol {

// ------------------------Fonctions d'accès - propriété-------------------------

    // tableau(p) retourne une matrice représentant l'état du plateau p
    // tableau: Plateau -> [[Carte]]
    // PréCondition : Le plateau est un tableau rempli de cartes
    private var tableau: [[Carte]]

    // taille du plateu
    public var taille : Int {self.tableau.count}

    // calculPointPlateau(p) calcul le nombre total de point sur le plateau p
    // calculPointPlateau: Plateau -> Int
    // PréCondition : le plateau est rempli de cartes
    public var calculPointPlateau :  Int {
        // Initialisation du nombre de points
        var point: Int = 0
        // matrice pour marquer les cartes qui sont à annuler 
        var tableau_carte_a_annuler = [[Bool]](repeating: [Bool](repeating: false, count: self.tableau.count), count: self.tableau.count)
        // parcourt de chaque ligne et chaque colonne du plateau
        for i: Int in 0..<self.tableau.count {  
            for j: Int in 0..<self.tableau.count {
                // on récupère la valeur de la carte à la position i,j
                let valeurCarte: Int = tableau[i][j].numeroCarte  // ! fait l'affectation si jamais c'est pas nul

                // vérifie si une carte voisine possède la même valeur 
                // si oui, les deux cartes passent à true dans le tableau_carte_a-annuler 
                if i>0 && tableau[i-1][j].numeroCarte == valeurCarte {
                    tableau_carte_a_annuler[i-1][j] = true
                    tableau_carte_a_annuler[i][j] = true
                }
                if i<self.tableau.count - 1 && tableau[i+1][j].numeroCarte == valeurCarte {
                    tableau_carte_a_annuler[i+1][j] = true
                    tableau_carte_a_annuler[i][j] = true
                }
                if j>0 && tableau[i][j-1].numeroCarte == valeurCarte {
                    tableau_carte_a_annuler[i][j-1] = true
                    tableau_carte_a_annuler[i][j] = true
                }
                if j<self.tableau.count - 1 && tableau[i][j+1].numeroCarte == valeurCarte {
                    tableau_carte_a_annuler[i][j+1] = true
                    tableau_carte_a_annuler[i][j] = true
                }
                // si la carte n'a pas été annulée (false), on ajoute sa valeur aux points
                if tableau_carte_a_annuler[i][j] == false {
                    point = point + tableau[i][j].numeroCarte
                }
            }    
        } 
        return point
    } 

    // estPlein(p) vérifie si le plateau est plein (aucune case défaussée)                            
    // estPlein: Plateau -> Bool
    // précondition : le plateau est un tableau de cartes
    // postcondition : retourne true si toutes les cases sont occupées, false sinon
    public var estPlein : Bool {
        //index pour parcourir les lignes
        var i : Int = 0
        //index pour parcourir les colonnes
        var j : Int = 0 
        // si on est encore dans le tableau on continue
        while i != self.tableau.count { 
            // on réinitialise l'index des colonnes à 0 à chaque début de ligne
            j=0 
            // si on est encore dans le tableau on continue
            while j != self.tableau[i].count{ 
                // si une case est défaussé alors le tableau n'est pas plein, on retourne false
                if tableau[i][j].estDefausse {
                    return false
                } 
                // on passe à la colonne suivante
                j=j+1
            }
            // on passe à la ligne suivante
            i=i+1
        }
        return true
    }


    // description(p) affiche le plateau p sous forme d'une chaine
    // description: Plateau -> String
    // Précondition : le tableau est initialisé
    public var description : String {
        // on récupère le nombre de ligne dans le plateau                                            
        let lignes: Int = self.tableau.count
        // on récupère le nombre de colonne dans le plateau, 0 si aucune colonne
        let colonnes: Int = self.tableau.first?.count ?? 0
        // initialisation de la chaine qui contiendra l'affichage du plateau
        var str: String = ""

        // vérifie si le tableau à des lignes et des colonnes
        // affichage d'un message d'erreur et retourne une chaine vide si le plataau est vide
        guard lignes > 0 && colonnes > 0 else {
            print("Grille vide.")
            return ""
        }
        
        // calculer la largeur maximale pour chaque colonne en tenant compte de toutes les lignes
        var largeursColonnes: [Int] = [Int](repeating: 0, count: colonnes)
        
        // parcourt de chaque ligne pour ajuster la longueur des colonnes
        for ligne: [Carte] in self.tableau {
            for (index,carte) in ligne.enumerated() {
                // calcul de la largeur de la carte (nombre de caractère)
                let largeurCarte = carte.description.count
                largeursColonnes[index] = max(largeursColonnes[index], largeurCarte)
            }
        }

        // fonction pour formater une ligne de tableau en fonction de la largeur de chaque colonne
        func ligneDetableau(_ tableau: [Carte]) -> String {
            return tableau.enumerated().map { (index, carte) in
                // récupère la chaine affichée pour chaque carte
                let contenuCarte = carte.description
                // calcul de l'espace pour l'alignement
                let padding = largeursColonnes[index] - contenuCarte.count
                // ajoute le padding à la carte
                return "│" + contenuCarte + String(repeating: " ", count: padding)
                // jointure des cartes avec des séparateurs 
            }.joined() + "│"
        }
        
        // bordure supérieure
        let bordureHaut = "╭" + largeursColonnes.map { String(repeating: "─", count: $0) }.joined(separator: "┬") + "╮"
        // ajout de la bordure au début de la chaine d'affichage
        str += bordureHaut + "\n"
        // parcourt de chaque ligne du plateau
        for (i, ligne) in tableau.enumerated() {
            // Afficher la ligne de tableau
            str+=ligneDetableau(ligne) + "\n"
            
            // Bordures de séparation entre les lignes
            if i < lignes - 1 {
                let bordureMilieu = "├" + largeursColonnes.map { String(repeating: "─", count: $0) }.joined(separator: "┼") + "┤"
                // ajout de la bordure au milieu
                str+=bordureMilieu + "\n"
            }
        }
        
        // bordure inférieure
        let bordureBas = "╰" + largeursColonnes.map { String(repeating: "─", count: $0) }.joined(separator: "┴") + "╯"
        // ajout de la bordure inferieure à la chaine
        return str + bordureBas 
    }
    
   
// ------------------------Fonctions d'accès - requête-------------------------

    // getCarte(p, l, c) récupère la carte située à la ligne l et à la colonne c du plateau p
    // getCarte: Plateau x (Int, Int) -> Carte
    // Précondition : 0 <= ligne < plateau.taille
    //                0 <= colonne < plateau.taille
    public func getCarte(ligne: Int, colonne: Int) -> Carte  {
        // retourne la carte à la position donnée
        return self.tableau[ligne][colonne] 
    }


// --------------------------Fonction de création--------------------------

    // init(t) crée un plateau avec t pour taille du plateau 
    // init : Int -> Plateau
    // PréCondition : taille >= 2 (le plateau doit être d'au moins 2x2)
    // PostCondition : Le plateau est initialisé avec des cartes vides (numéro = 1)
    public init(in taille: Int) {
        // création d'un tableau rempli de cartes de valeur 1
        self.tableau = [[Carte]](repeating: [Carte](repeating: Carte(in:1), count: taille), count: taille)
    } 


// --------------------------Fonctions de modifications--------------------------

    // setCarte(p, l, c, carte) modifie la carte située à la ligne l et à la colonne c du plateau p par la carte carte
    // setCarte: Plateau x (Int, Int) x Carte -> Plateau
    // Précondition : 0 <= ligne < plateau.taille
    //                0 <= colonne < plateau.taille
    public mutating func setCarte(ligne: Int,colonne : Int,carte : Carte) {
        self.tableau[ligne][colonne] = carte
    }

    // defausseCarte(l, c) défausse la carte situé à la ligne l et la colonne c
    // defausseCarte: Int x Int -> Plateau
    // PréCondition : 0 <= ligne < plateau.taille 
    //                0 <= colonne < plateau.taille
    // PostCondition : La carte à la position spécifiée est défaussée
    public mutating func defausseCarte(ligne:Int,colonne:Int){
        // appelle la méthode defausse 
        self.tableau[ligne][colonne].defausse() 
    }
    
    // pousse(ca, l, c, s) déplace la carte c dans le sens s donné (Haut, Bas, Gauche, Droite) à la ligne l et à la colonne c                           
    // pousse: Carte x Int x Int x Sens) -> Plateau
    // PréCondition : 0 <= ligne < plateau.taille
    //                0 <= colonne < plateau.taille
    //                sens est une direction valide
    // PostCondition : La carte est déplacée selon le sens spécifié (Haut, Bas, Gauche, Droite)
    public mutating func pousse(in carte:Carte,in ligne:Int,in colonne:Int,in sens:Sens) -> Self {
        // taille du tableau
        let n:Int  = self.tableau.count

        // vérifie le sens du déplacement et effectue l'action
        switch sens{
            //on déplace la carte vers le haut
            case .HAUT:
                // on vérifie que la ligne n'est pas la première ligne
                guard ligne != 0 else {return self} 
                // on stocke la première carte de la colonne
                var temp0 : Carte = self.tableau[0][colonne] 
                // on la remplace par la carte en paramètre 
                self.tableau[0][colonne] = carte 
                // on déplace les cartes de la ligne 1 à la ligne en paramètre
                for i: Int in 1...ligne{ 
                    // on stocke la carte actuelle
                    let temp1: Carte = self.tableau[i][colonne] 
                    // on la remplace par la carte temp0
                    self.tableau[i][colonne] = temp0 
                    //on stocke la carte
                    temp0 = temp1 
                }
                return self

            // On déplace la carte vers le bas
            case .BAS:
                // on vérifie que la ligne n'est pas la dernière ligne
                guard ligne != n-1 else {return self} 
                // on stocke la carte du bas
                var temp0 : Carte = self.tableau[n-1][colonne] 
                // on la remplace par la carte en paramètre
                self.tableau[n-1][colonne] = carte 
                // on déplace les cartes de la ligne suivante à la dernière ligne
                for i:Int in 1...n-1-ligne{ 
                    // on stocke la deuxième carte en partant du bas
                    let temp1:Carte = self.tableau[n-1-i][colonne] 
                    // on la remplace par la carte temp0
                    self.tableau[n-1-i][colonne] = temp0 
                    // on stocke la carte
                    temp0 = temp1 
                }

            // On déplace la carte vers la gauche
            case .GAUCHE:
                // on vérifie que la colonne n'est pas la première colonne
                guard colonne != 0 else {return self} 
                // on stocke la carte de gauche
                var temp0 : Carte = self.tableau[ligne][0] 
                // on la remplace par la carte en paramètre
                self.tableau[ligne][0] = carte 
                // parcourt les colonnes de la deuxième position à la position de la colonne spécifiée
                for i:Int in 1...colonne{ 
                    let temp1:Carte = self.tableau[ligne][i] // on stocke la deuxième carte à gauche
                     // on la remplace par la carte temp0
                    self.tableau[ligne][i] = temp0 
                    // on stocke la carte
                    temp0 = temp1 
                }

            // On déplace la carte vers la droite
            case .DROITE:
                // on vérifie que la ligne n'est pas la dernière ligne
                guard colonne != n-1 else {return self} 
                // on stocke la carte de droite
                var temp0 : Carte = self.tableau[ligne][n-1] 
                // on la remplace par la carte en paramètre
                self.tableau[ligne][n-1] = carte 
                // parcourt les colonnes de la dernière colonne jusqu'à la position spécifiée par colonne
                for i:Int in 1...n-1-colonne{ 
                    // on stocke la deuxième carte en partant du bas
                    let temp1:Carte = self.tableau[ligne][n-1-i] 
                    // on la remplace par la carte temp0
                    self.tableau[ligne][n-1-i] = temp0 
                    // on stocke la carte
                    temp0 = temp1 
                }
        }
        return self
    }

}