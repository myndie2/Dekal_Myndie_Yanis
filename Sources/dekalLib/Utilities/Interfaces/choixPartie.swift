public func choixTypePartie()-> TypePartie {
    //Demande quel type de partie va être joué.
    //Redemande en cas de non conformité de la réponse.
    //résultat type : TypePartie 
    
    print("choisissez un type de partie.")
    var choixTypePartie : String? = readLine()
    
    while choixTypePartie != "Simple" && choixTypePartie != "Standard" {
        print(choixTypePartie!)
        choixTypePartie = readLine()
    }// arrết choixTypePartie == "Simple" || choixTypePartie == "Standard"
    if choixTypePartie == "Simple" {
        return TypePartie.SIMPLIFIEE
    }else{
        return TypePartie.STANDARD
    }
}

public func choixNombreJoueur(in typePartie : TypePartie) -> Int {
    //Demande le nombre de joueurs
    //Redemande en cas de mauvais type
    //Post :  nombreDeJoueur Entier
    //résultat : nombreDeJoueur >= 2
    switch typePartie {
        case .SIMPLIFIEE:
            return 2
        case .STANDARD,.AMELIOREE,.COMPLETE:
            print("choisissez un nombre de joueur compris entre 2 et 4")
            var choixNombre : Int? = Int(readLine()!)

            while choixNombre != 2 && choixNombre != 3 && choixNombre != 4 {
                print("entrez un chiffre entre 2 et 4")
                choixNombre = Int(readLine()!)
            } // arret :  choixNombre = 2,3 ou 4
            return choixNombre!
    }
    // récupère l'entrée du joueur 
    
     // retourne l'entier
}