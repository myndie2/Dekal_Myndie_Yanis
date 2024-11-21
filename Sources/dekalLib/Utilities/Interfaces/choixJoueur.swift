func choixNomJoueur() -> Joueur {
    //Demande le nom du joueur et crée un joueur.
    //résultat : nouveau Joueur
    print("choississez un nom.")
    
    var choixNom : String? = readLine()! // récupère l'entrée du joueur 
    while choixNom == "" {
        print("veillez à rentrer un nom")
        choixNom = readLine()
    }// arret :  choixNom != ""
    return Joueur(in: choixNom!,in: Partie.typePartie) // retourne le joueur crée avec ce nom.
}

func choixCarteJoueur(joueur : inout JoueurProtocol) -> (Int,Int) {
    // le choix de la carte du joueur dans son plateau
    var x : Int = Int(readLine()!)!
    var y : Int = Int(readLine()!)!

    let n = joueur.plateauJoueur.tableau.count // taille plateau joueur

    while ( x >= n || x < 0) || ( y >= n || y < 0 ) || joueur.plateauJoueur.getCarte(ligne: x, colonne: y).estRetourne{
        print("En dehors de la grille ou carte déjà retourné.")
        x = Int(readLine()!)!
        y = Int(readLine()!)!
    }// (x >= 0 && x < n) && ( y >= 0 && y < n) && !carte.retournée
    joueur.plateauJoueur.defausseCarte(ligne: x, colonne: y)
    return (x,y)
}

func choixDefausseJoueur(_ defausse:inout [CarteProcotol?],_ joueur:inout JoueurProtocol) -> CarteProcotol{
    var x : Int = Int(readLine()!)!
    var r : CarteProcotol? = nil
    while (x < defausse.count || x >= 0) ||  r == nil {  
        if let s = defausse[x] { 
            r = s
        }
        x = Int(readLine()!)!
        
    }// r != nil 
    r!.pose(in: joueur)
    defausse[x] = nil
    return r!
}

func choixSensJoueur() -> Sens{
    var x:String = readLine()!
    var r : Sens? = nil
    while r == nil{
        if x == "haut" || x == "h"{
            r = .HAUT
        }else if x == "bas" || x == "b"{
            r = .BAS
        }else if x == "gauche" || x == "g"{
            r = .GAUCHE
        }else if x == "droite" || x == "d"{
            r = .DROITE
        }else {
            r = nil
            x = readLine()!
        }
        
    }
    return r!
}

func choixTypePartie(){

}