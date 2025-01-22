// Ces fonctions permettent de gérer la création des joueur avec un nom qu'ils auront choisi
// ainsi que le choix des cartes pendant la partie


// choixNomJoueur(t) crée un joueur avec un nom, pour un type de partie t spécifique
// choixNomJoueur: TypePartie -> Joueur
public func choixNomJoueur(_ typePartie: TypePartie) -> Joueur {
    // on demande au joueur de choisir un nom
    print("choississez un nom : ",terminator: "")
    // on récupère la réponse du joueur 
    var choixNom : String? = readLine()! 
    // tant que l'utilisateur ne rentre pas de nom, on lui redemande son nom
    while choixNom == "" {
        print("veillez à rentrer un nom")
        choixNom = readLine()
    }// arret :  choixNom != ""
    // retourne le joueur crée avec ce nom
    return Joueur(in: choixNom!,in: typePartie) 
}

// demanderNomsJoueurs(n, t) permet aux joueurs (n joueurs) selon le type de partie t de saisir leur noms
// demanderNomsJoueurs : Int x TypePartie -> [Joueur]
// résultat: liste de joueurs initialisée avec les noms saisis
public func demanderNomsJoueurs(nombreJoueurs: Int, typePartie: TypePartie) -> [Joueur] {
    // initialisation d'une liste de joueurs avec des noms vide
    var joueur: [Joueur] = [Joueur](repeating: Joueur(in: "", in: typePartie), count: nombreJoueurs)
    Joueur.NombreJoueurCree -= 1
    for i: Int in 0..<nombreJoueurs {
        print("Entrez le nom du joueur \(i + 1): ",terminator: "")
        // lecture de l'entrée de l'utilisateur, si un nom est fourni, on l'utilise pour créer le joueur
        if let nom: String = readLine() {
            joueur[i] = Joueur(in: nom, in: typePartie)
        }
    }
    // retourne la liste de joueurs
    return joueur
}

// choixCarteJoueur(j) permet au joueur j de choisir une carte dans son plateau
// choixCarteJoueur: Joueur -> Carte                                                                 
// résultat: revoie un tuple de la position choisie
public func choixCarteJoueur(joueur: inout Joueur) -> Carte{
    // déclaration des variables pour stocker les coordonnées x et y de la carte choisit
    var x: Int? = nil
    var y: Int? = nil
    // taille du plateau du joueur
    let n = joueur.plateauJoueur.taille
    // boucle demandant à l'utilisateur de choisir une carte tant que l'entrée est invalide 
    while true {
        print("Entrez la ligne de la carte : ",terminator: "")
        if let inputX = readLine(), let valeurX = Int(inputX), valeurX >= 0, valeurX < n {
            // si l'entrée est valide, on assigne la valeur de x
            x = valeurX
        } else {
            print("Entrée invalide. Veuillez entrer un nombre entier valide pour la ligne.")
            // si l'entrée est invalide, on recommence la boucle
            continue
        }
        // demande à l'utilisateur de saisir la colonne de la carte
        print("Entrez la colonne de la carte : ",terminator: " ")
        if let inputY = readLine(), let valeurY = Int(inputY), valeurY >= 0, valeurY < n {
            // si l'entrée est valide, on assigne la valeur de y
            y = valeurY
        } else {
            print("Entrée invalide. Veuillez entrer un nombre entier valide pour la colonne.")
            // si l'entrée est invalide, on recommence la boucle
            continue
        }
        // on verifie si la carte à la position donnée est retournée, sinon on redemande
        if let x = x, let y = y, !joueur.plateauJoueur.getCarte(ligne: x, colonne: y).estRetourne {
            // si la carte est valide, on sort de la boucle
            break
        } else {
            print("En dehors de la grille ou carte déjà retournée. Essayez encore.")
        }
    }
    return joueur.defausse(in: x!, in: y!)
}

// choixDefausseJoueur(d, j) permet au joueur j de choisir une carte dans la defausse d
// choixDefausseJoueur: [Carte?] x Joueur -> Carte
// resultat: on retourne la carte choisie
public func choixDefausseJoueur(_ defausse: inout [Carte?], _ joueur: inout Joueur) -> Carte {
    // variables pour stocker la carte choisie
    var r: Carte? = nil
    var x: Int? = nil
    // on redemande une saisie tant que la carte qui est choisie est nulle
    while r == nil {
        print("Entrez l'index de la carte que vous souhaitez choisir : ",terminator: "")
        // si l'index est valide
        if let input = readLine(), let index = Int(input), index >= 0, index < defausse.count {
            // on verifie si la carte existe à cet index
            if let carte = defausse[index] {
                r = carte
                // on retire la carte de la defausse
                defausse[index] = nil
            } else {
                print("Aucune carte à cet index. Essayez encore.")
            }
        } else {
            print("Entrée invalide. Veuillez entrer un index valide.")
        }
    }
    // la carte est associee au joueur 
    r!.pose(in: joueur)
    return r!
}


// choixSensJoueur(j) permet au joueur j de choisir dans quel sens il va pousser sa carte 
// la position du choix du joueur détermine si le coup est possible
// choixSensJoueur: Joueur -> Sens
public func choixSensJoueur(_ joueur:Joueur) -> Sens{
    //permet au joueur de choisir dans quel sens il va pousser sa carte 
    //la position du choix du joueur détermine si le coup est possible.
    //ne permet pas au joueur un autre choix que les choix possibles.
    var x:String = ""
    var r : Sens? = nil
    // on récupère les choix possibe pour le sens 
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
        // si l'entrée est invalide on recommence la saisie
        }else {
            r = nil
            x = readLine()!
        }

    }
    return r!
}


// choixSensPossible(j) permet de déterminer les sens possibles dans lesquels le joueur j pourrait se déplacer
// choixSensPossible: Joueur -> [Sens]
func choixSensPossible(_ joueur:Joueur) -> [Sens]{
    // Joueur -> [Sens]
    // récupère la position du choix du joueur
    let choix = joueur.choixJoueur
    // taille du plateau
    let n = joueur.plateauJoueur.taille - 1

    // vérifie les positions possibles en fonction de la ligne et de la colonne
    if choix.0 == 0 {
        if choix.1 == 0 {
            // Choix possible: bas ou droite
            return [.BAS,.DROITE]
        }else if choix.1 == n {
            // Choix possible: bas ou gauche
            return [.BAS,.GAUCHE]
        }else{
            // Choix possible: bas, gauche ou droite
            return [.BAS,.GAUCHE,.DROITE]
        }
    }else if choix.0 == n{
        if choix.1 == 0 {
            // Choix possible: haut ou droite
            return [.HAUT,.DROITE]
        }else if choix.1 == n {
            // Choix possible: haut ou gauche
            return [.HAUT,.GAUCHE]
        }else{
            // Choix possible: haut, gauche ou droite
            return [.HAUT,.GAUCHE,.DROITE]
        }
    }else{
        if choix.1 == 0 {
            // Choix possible: haut, bas ou droite
            return [.HAUT,.BAS,.DROITE]
        }else if choix.1 == n {
            // Choix possible: haut, bas ou gauche
            return [.HAUT,.BAS,.GAUCHE]
        }else{
            // Choix possible: haut, bas, gauche ou droite
            return [.HAUT,.BAS,.GAUCHE,.DROITE]
        }
    }
}