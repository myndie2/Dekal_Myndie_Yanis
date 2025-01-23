// Ces fonctions demandent à l'utilisateur de choisir le type de partie et le nombre de joueur
// en fonction du type de la partie

// choixTypePartie() demande quel type de partie va être joué
// redemande en cas de non conformité de la réponse
// choixTypePartie -> TypePartie                                                 
// résultat: TypePartie 
public func choixTypePartie()-> TypePartie {
    // affiche un message pour demander le type de la partie choisi
    print("choisissez un type de partie : ",terminator: "")
    // récupération de la réponse de l'utilisateur
    var choixTypePartie : String? = readLine()

    // tant que la réponse n'est pas "Simple ou "Standard", on réitère la demande
    while choixTypePartie != "Simple" && choixTypePartie != "Standard" {
        print(choixTypePartie!)
        choixTypePartie = readLine()
    }// arrết choixTypePartie == "Simple" || choixTypePartie == "Standard"

    // si l'utilisateur choisit simple, on retourne le type de partie simplifiee
    if choixTypePartie == "Simple" {
        return TypePartie.SIMPLIFIEE
    // sinon, le type de la partie standard
    }else{
        return TypePartie.STANDARD
    }
}

// choixNombreJoueur(t) demande le nombre de joueurs en fonction du type de la partie t
// redemande en cas de mauvais type
// choixNombreJoueur: TypePartie -> Int 
// postCondition : nombreDeJoueur est un Int
// résultat : nombreDeJoueur >= 2
public func choixNombreJoueur(in typePartie : TypePartie) -> Int {
    switch typePartie {
        // si le type de partie est simplifié, on fixe le nombre de joueurs à 2
        case .SIMPLIFIEE:
            return 2
        // si le type de partie est standard, amélioré ou complet
        case .STANDARD,.AMELIOREE,.COMPLETE:
            // demande à l'utilisateur de choisir un nombre de joueur entre 2 et 4
            print("choisissez un nombre de joueur compris entre 2 et 4 : ",terminator: "")
            // récupère la réponse de l'utilisateur
            var choixNombre : Int? = Int(readLine()!)

            // tant que le nombre de joueur retourné n'est pas 2,3 ou 4, on redemande
            while choixNombre != 2 && choixNombre != 3 && choixNombre != 4 {
                print("entrez un chiffre entre 2 et 4")
                print("choisissez un nombre de joueur compris entre 2 et 4 : ",terminator: "")
                choixNombre = Int(readLine()!)
            } // arret :  choixNombre = 2,3 ou 4
            return choixNombre!
    }
}


// choixNombreManche() demande le nombre de manche que l'utilisateur souhaite
// choixNombreManche: -> Int 
// résultat : nombreDeJoueur >= 1
public func choixNombreManche() -> Int {
    // demande à l'utilisateur de choisir un nombre de joueur entre 2 et 4
    print("choisissez un nombre manches à jouer : ",terminator: "")
    // récupère la réponse de l'utilisateur
    var choixNombre : Int? = Int(readLine() ?? "0")

    // tant que le nombre de joueur retourné n'est pas 2,3 ou 4, on redemande
    while let n: Int = choixNombre ,n <= 0 {
        print("entrez un nombre positif supérieur à zéro.")
        choixNombre = Int(readLine() ?? "0")
    } // arret :  choixNombre = 2,3 ou 4
    return choixNombre!
}