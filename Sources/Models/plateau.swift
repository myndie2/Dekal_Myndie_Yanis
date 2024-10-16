struct Plateau : PlateauProtocol {
    var tableau: [[CarteProcotol?]]
    
    init(in taille: Int) {
        //crée un plateau vide de taille : taille x taille
        self.tableau = [[CarteProcotol?]](repeating: [CarteProcotol?](repeating: nil, count: taille), count: taille)
    }

    func estPlein() -> Bool {
        //Parcours le tableau est vérifie qu'aucune des cases c'est "vide"

        var i : Int = 0 //index pour parcourir les lignes
        var j : Int = 0 //index pour parcourir les colonnes

        while i != self.tableau.count { // si on est encore dans le tableau on continue
            j=0 // on se remet à la première colonne après chaque ligne.
            while j != self.tableau[i].count{ // si on est encore dans le tableau on continue
                guard let _ = self.tableau[i][j] else { // si une case ne contient pas de carte alors le tableau n'est pas plein
                    return false
                } 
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
        guard let c : CarteProcotol = self.tableau[ligne][colonne] else{return Carte(in: 1)} // on verifie que la case n'est pas vide 
        return c // 
    }


    func affiche() -> String {
        //affiche le tableau avec uniquement les valeur des cartes.
        var string : String = ""
        for i in 0..<self.tableau.count{
            for j in 0..<self.tableau.count{
                string += String(self.tableau[i][j]!.affiche())
            }
            string += "\n"
        }
        return string
    }

    
    func calculPointPlateau() -> Int {
        return 0 
    }


    mutating func pousse(in carte:CarteProcotol,in ligne:Int,in colonne:Int,in sens:Sens) -> Self {
        // la carte est celle qui vient de la défausse. ligne et colonne sont la position du trou ou sont poussées les cartes. 
        // Préconditons : 0 < ligne,colonne < tableau.count,  sens : Sens
        // Post : tableau modifié -> carte décalé dans sens
        let n:Int  = self.tableau.count // taille du tableau

        switch sens{
            case .HAUT:
                //on prend la carte du haut si la ligne de la carte
                guard ligne != 0 else {return self} // on vérifie que la ligne n'est pas la première ligne
                var temp0 : CarteProcotol = self.tableau[0][colonne]!  // en prend la carte du haut
                self.tableau[0][colonne] = carte // on la remplace par la carte en paramètre 
                for i: Int in 1...ligne{ // de la deuxième case à la ligne en paramètre
                    let temp1: CarteProcotol? = self.tableau[i][colonne]! // on stocke la deuxième carte
                    self.tableau[i][colonne] = temp0 // on la remplace par la précedente
                    temp0 = temp1! //on stocke la carte
                }
                return self
            case .BAS:
                guard ligne != n-1 else {return self} // on vérifie que la ligne n'est pas la dernière ligne
                var temp0 : CarteProcotol = self.tableau[n-1][colonne]! // on stocke la carte du bas
                self.tableau[n-1][colonne] = carte // on la remplace par la carte en paramètre
                for i:Int in 1...n-1-ligne{ // de la deuxième à la dernière ligne.
                    let temp1:CarteProcotol? = self.tableau[n-1-i][colonne]! // on stocke la deuxième carte en partant du bas
                    self.tableau[n-1-i][colonne] = temp0 // on la remplace par la carte temp0
                    temp0 = temp1! // on stocke la carte
                }
            case .GAUCHE:
                guard colonne != 0 else {return self} // on vérifie que la colonne n'est pas la première colonne
                var temp0 : CarteProcotol = self.tableau[ligne][0]! // on stocke la carte de gauche
                self.tableau[ligne][0] = carte // on la remplace par la carte en paramètre
                for i:Int in 1...colonne{ // de la deuxième colonne à colonne.
                    let temp1:CarteProcotol? = self.tableau[ligne][i]! // on stocke la deuxième carte à gauche
                    self.tableau[ligne][i] = temp0 // on la remplace par la carte temp0
                    temp0 = temp1! // on stocke la carte
                }
            case .DROITE:
                guard ligne != n-1 else {return self} // on vérifie que la ligne n'est pas la dernière ligne
                var temp0 : CarteProcotol = self.tableau[ligne][n-1]! // on stocke la carte du bas
                self.tableau[ligne][n-1] = carte // on la remplace par la carte en paramètre
                for i:Int in 1...n-1-colonne{ // de la deuxième à la dernière ligne.
                    let temp1:CarteProcotol? = self.tableau[ligne][n-1-i]! // on stocke la deuxième carte en partant du bas
                    self.tableau[ligne][n-1-i] = temp0 // on la remplace par la carte temp0
                    temp0 = temp1! // on stocke la carte
                }
        }
        return self
    }
}