public func choixNomJoueur(_ typePartie: TypePartie) -> Joueur {
    //Demande le nom du joueur et crée un joueur.
    //résultat : nouveau Joueur
    print("choississez un nom.")
    
    var choixNom : String? = readLine()! // récupère l'entrée du joueur 
    while choixNom == "" {
        print("veillez à rentrer un nom")
        choixNom = readLine()
    }// arret :  choixNom != ""
    return Joueur(in: choixNom!,in: typePartie) // retourne le joueur crée avec ce nom.
}

public func choixCarteJoueur(joueur: inout Joueur) -> Carte{
    // Le joueur choisit une carte dans son plateau
    // revoie un tuple de la position choisie
    var x: Int? = nil
    var y: Int? = nil
    let n = joueur.plateauJoueur.tableau.count // Taille du plateau du joueur

    while true {
        print("Entrez la ligne de la carte :")
        if let inputX = readLine(), let valeurX = Int(inputX), valeurX >= 0, valeurX < n {
            x = valeurX
        } else {
            print("Entrée invalide. Veuillez entrer un nombre entier valide pour la ligne.")
            continue
        }
        print("Entrez la colonne de la carte :")
        if let inputY = readLine(), let valeurY = Int(inputY), valeurY >= 0, valeurY < n {
            y = valeurY
        } else {
            print("Entrée invalide. Veuillez entrer un nombre entier valide pour la colonne.")
            continue
        }
        if let x = x, let y = y, !joueur.plateauJoueur.getCarte(ligne: x, colonne: y).estRetourne {
            break
        } else {
            print("En dehors de la grille ou carte déjà retournée. Essayez encore.")
        }
    }
    return joueur.defausse(in: x!, in: y!)
}


public func choixDefausseJoueur(_ defausse: inout [Carte?], _ joueur: inout Joueur) -> Carte {
    // Le joueur choisit une carte dans la défausse qui est renvoyée.
    var r: Carte? = nil
    var x: Int? = nil
    
    while r == nil {
        print("Entrez l'index de la carte que vous souhaitez choisir :")
        if let input = readLine(), let index = Int(input), index >= 0, index < defausse.count {
            if let carte = defausse[index] {
                r = carte
                defausse[index] = nil
            } else {
                print("Aucune carte à cet index. Essayez encore.")
            }
        } else {
            print("Entrée invalide. Veuillez entrer un index valide.")
        }
    }
    
    r!.pose(in: joueur)
    return r!
}

public func choixSensJoueur(_ joueur:Joueur) -> Sens{
    //permet au joueur de choisir dans quel sens il va pousser sa carte 
    //la position du choix du joueur détermine si le coup est possible.
    //ne permet pas au joueur un autre choix que les choix possibles.
    var x:String = ""
    var r : Sens? = nil
    let csp = choixSensPossible(joueur)
    print("les choix possible sont :")
    print(afficheChoixPossible(csp))
    while r == nil {
        // vérification de l'entrée.
        if csp.contains(.HAUT) && (x == "haut" || x == "h"){
            r = .HAUT
        }else if csp.contains(.BAS) && (x == "bas" || x == "b"){
            r = .BAS
        }else if csp.contains(.GAUCHE) && (x == "gauche" || x == "g"){
            r = .GAUCHE
        }else if csp.contains(.DROITE) && (x == "droite" || x == "d"){
            r = .DROITE
        }else {
            r = nil
            x = readLine()!
            if x != "" {
                print("choix non possible !")
            }
        }

        
    }
    return r!
}

// à déplacer dans joueur.
func choixSensPossible(_ joueur:Joueur) -> [Sens]{
    // Joueur -> [Sens]
    let choix = joueur.choixJoueur
    let n = joueur.plateauJoueur.tableau.count-1
    if choix.0 == 0 {
        if choix.1 == 0 {
            return [.BAS,.DROITE]
        }else if choix.1 == n {
            return [.BAS,.GAUCHE]
        }else{
            return [.BAS,.GAUCHE,.DROITE]
        }
    }else if choix.0 == n{
        if choix.1 == 0 {
            return [.HAUT,.DROITE]
        }else if choix.1 == n {
            return [.HAUT,.GAUCHE]
        }else{
            return [.HAUT,.GAUCHE,.DROITE]
        }
    }else{
        if choix.1 == 0 {
            return [.HAUT,.BAS,.DROITE]
        }else if choix.1 == n {
            return [.HAUT,.BAS,.GAUCHE]
        }else{
            return [.HAUT,.BAS,.GAUCHE,.DROITE]
        }
        
    }
}