struct Plateau : PlateauProtocol {
    var tableau: [[CarteProcotol]]


    init(in taille: Int) {
        //crée un plateau vide de taille : taille x taille
        // Pré : taille >= 2
        self.tableau = [[CarteProcotol]](repeating: [CarteProcotol](repeating: Carte(in:1), count: taille), count: taille)
    } 


    func estPlein() -> Bool {
        //Parcours le tableau est vérifie qu'aucune des cases c'est "vide"

        var i : Int = 0 //index pour parcourir les lignes
        var j : Int = 0 //index pour parcourir les colonnes

        while i != self.tableau.count { // si on est encore dans le tableau on continue
            j=0 // on se remet à la première colonne après chaque ligne.
            while j != self.tableau[i].count{ // si on est encore dans le tableau on continue
                if tableau[i][j].estDefausse {
                    return false
                } // si une case est défaussé alors le tableau n'est pas plein
                j=j+1
            }
            i=i+1
        }
        return true
    }


    func getCarte(ligne: Int, colonne: Int) -> CarteProcotol  {
        // Récupère et renvoie la carte à la position ligne colonne dans le tableau.
        // Pré :  0 > ligne/colonne > tableau.count-1
        // Résultat : c : Carte carte à la position ligne colonne dans le tableau du plateau.  
        let c : CarteProcotol = self.tableau[ligne][colonne] // on verifie que la case n'est pas vide 
        return c // 
    }

    mutating func defausseCarte(ligne:Int,colonne:Int){
        //// Récupère et renvoie la carte à la position ligne colonne dans le tableau.
        //Permet de modifier la carte.
        self.tableau[ligne][colonne].defausse() 
    }
    
    func affiche() -> String {
        let lignes: Int = self.tableau.count
        let colonnes: Int = self.tableau.first?.count ?? 0
        
        var str: String = ""

        guard lignes > 0 && colonnes > 0 else {
            print("Grille vide.")
            return ""
        }
        
        // Calculer la largeur maximale pour chaque colonne en tenant compte de toutes les lignes
        var largeursColonnes: [Int] = [Int](repeating: 0, count: colonnes)
        
        for ligne: [CarteProcotol] in self.tableau {
            for (index,carte) in ligne.enumerated() {
                let largeurCarte = carte.affiche().count
                largeursColonnes[index] = max(largeursColonnes[index], largeurCarte)
            }
        }

        //print(largeursColonnes)
        
        // Fonction pour formater une ligne de tableau en fonction de la largeur de chaque colonne
        func ligneDetableau(_ tableau: [CarteProcotol]) -> String {
            return tableau.enumerated().map { (index, carte) in
                let contenuCarte = carte.affiche()
                let padding = largeursColonnes[index] - contenuCarte.count
                return "│" + contenuCarte + String(repeating: " ", count: padding)
            }.joined() + "│"
        }
        
        // Bordure supérieure
        let bordureHaut = "╭" + largeursColonnes.map { String(repeating: "─", count: $0) }.joined(separator: "┬") + "╮"
        str += bordureHaut + "\n"
        
        for (i, ligne) in tableau.enumerated() {
            // Afficher la ligne de tableau
            str+=ligneDetableau(ligne) + "\n"
            
            // Bordures de séparation entre les lignes
            if i < lignes - 1 {
                let bordureMilieu = "├" + largeursColonnes.map { String(repeating: "─", count: $0) }.joined(separator: "┼") + "┤"
                str+=bordureMilieu + "\n"
            }
        }
        
        // Bordure inférieure
        let bordureBas = "╰" + largeursColonnes.map { String(repeating: "─", count: $0) }.joined(separator: "┴") + "╯"
        return str + bordureBas 
    }
    
    func calculPointPlateau() -> Int {
        //calcule le nombre de point du tableau dans l'état actuel
        // Pré : self.estPlein == true
        // Res : point : int >= 0
        var point: Int = 0
        var tableau_carte_a_annuler = [[Bool]](repeating: [Bool](repeating: false, count: self.tableau.count), count: self.tableau.count)
        for i: Int in 0..<self.tableau.count {  //on veut le nombre de ligne
            for j: Int in 0..<self.tableau.count {
                let valeurCarte: Int = tableau[i][j].numeroCarte  // ! fait l'affectation si jamais c'est pas nul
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
                if tableau_carte_a_annuler[i][j] == false {
                    point = point + tableau[i][j].numeroCarte
                }
            }    
        } 
        return point
    } // c = 17n + 2


    mutating func pousse(in carte:CarteProcotol,in ligne:Int,in colonne:Int,in sens:Sens) -> Self {
        // la carte est celle qui vient de la défausse. ligne et colonne sont la position du trou ou sont poussées les tableau. 
        // Préconditons : 0 < ligne,colonne < tableau.count,  sens : Sens
        // Post : tableau modifié -> carte décalé dans sens
        let n:Int  = self.tableau.count // taille du tableau

        switch sens{
            case .HAUT:
                //on prend la carte du haut si la ligne de la carte
                guard ligne != 0 else {return self} // on vérifie que la ligne n'est pas la première ligne
                var temp0 : CarteProcotol = self.tableau[0][colonne]  // en prend la carte du haut
                self.tableau[0][colonne] = carte // on la remplace par la carte en paramètre 
                for i: Int in 1...ligne{ // de la deuxième case à la ligne en paramètre
                    let temp1: CarteProcotol = self.tableau[i][colonne] // on stocke la deuxième carte
                    self.tableau[i][colonne] = temp0 // on la remplace par la précedente
                    temp0 = temp1 //on stocke la carte
                }
                return self
            case .BAS:
                guard ligne != n-1 else {return self} // on vérifie que la ligne n'est pas la dernière ligne
                var temp0 : CarteProcotol = self.tableau[n-1][colonne] // on stocke la carte du bas
                self.tableau[n-1][colonne] = carte // on la remplace par la carte en paramètre
                for i:Int in 1...n-1-ligne{ // de la deuxième à la dernière ligne.
                    let temp1:CarteProcotol = self.tableau[n-1-i][colonne] // on stocke la deuxième carte en partant du bas
                    self.tableau[n-1-i][colonne] = temp0 // on la remplace par la carte temp0
                    temp0 = temp1 // on stocke la carte
                }
            case .GAUCHE:
                guard colonne != 0 else {return self} // on vérifie que la colonne n'est pas la première colonne
                var temp0 : CarteProcotol = self.tableau[ligne][0] // on stocke la carte de gauche
                self.tableau[ligne][0] = carte // on la remplace par la carte en paramètre
                for i:Int in 1...colonne{ // de la deuxième colonne à colonne.
                    let temp1:CarteProcotol = self.tableau[ligne][i] // on stocke la deuxième carte à gauche
                    self.tableau[ligne][i] = temp0 // on la remplace par la carte temp0
                    temp0 = temp1 // on stocke la carte
                }
            case .DROITE:
                guard ligne != n-1 else {return self} // on vérifie que la ligne n'est pas la dernière ligne
                var temp0 : CarteProcotol = self.tableau[ligne][n-1] // on stocke la carte du bas
                self.tableau[ligne][n-1] = carte // on la remplace par la carte en paramètre
                for i:Int in 1...n-1-colonne{ // de la deuxième à la dernière ligne.
                    let temp1:CarteProcotol = self.tableau[ligne][n-1-i] // on stocke la deuxième carte en partant du bas
                    self.tableau[ligne][n-1-i] = temp0 // on la remplace par la carte temp0
                    temp0 = temp1 // on stocke la carte
                }
        }
        return self
    }
}