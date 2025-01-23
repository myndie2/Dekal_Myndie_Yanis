// Ces fonctions permettent un affichage des plateau des joueurs côte à côte, ainsi que la défausse des cartes
// Elles gèrent un affichage en fonction de la taille du terminal et des choix des joueurs pendant la partie


// afficherGrillesCoteACote(g) retourne une chaîne représentant plusieurs grilles côte à côte
// afficherGrillesCoteACote : [Joueur] -> String
// précondition: chaque joueur doit avoir un plateau initialisé avec des données valides
public func afficherGrillesCoteACote(_ grilles : [Joueur])-> String {
    var str = ""
    var splitGrilles : [[Substring]] = [[Substring]](repeating: [], count: grilles.count)
    // découpage de chaque grille en sous chaine pour un affichage ligne par ligne
    for i in 0..<splitGrilles.count{
        splitGrilles[i] = grilles[i].description.split(separator: "\n")
    }
    // combine les lignes correspondantes de chaque grille en une seule chaine
    for i in 0..<splitGrilles[0].count{ 
        var ligne = ""
        for grille in splitGrilles {
            // ajout d'un espace entre les grilles
            ligne += grille[i] + " "
        }
        str += ligne + "\n"
    }
    return str
}


// afficheDefausse(d) retourne une chaîne représentant les cartes de la défausse
// afficheDefausse : [Carte?] -> String
// précondition: Les cartes dans la défausse doivent être valides ou nil
public func afficheDefausse(_ defausse:[Carte?])-> String{
    var bordureHaut = "╭"
    var centre = ""
    var bordureBas = "╰"
    // parcourt des cartes de la defausse pour construire les bordures et le contenu
    for i in 0..<defausse.count {
        if defausse[i] != nil {
            bordureHaut += String(repeating: "─", count: defausse[i]!.description.count)
            centre += "│" + defausse[i]!.description
            bordureBas += String(repeating: "─", count: defausse[i]!.description.count)
        }else{
            bordureHaut += String(repeating: "─", count: 3)
            centre += "│" + "   "
            bordureBas += String(repeating: "─", count: 3)
        }   
        // Bordures de séparation entre les colonnes
        if i < defausse.count - 1{ 
            bordureHaut += "┬"
            bordureBas  +=  "┴"
        }
    }   
    centre += "|\n"
    bordureHaut += "╮\n"
    bordureBas += "╯"
    
    return bordureHaut + centre + bordureBas
}


// affichePartie(g, d) retourne une chaîne représentant les grilles g et la défausse d côte à côte
// affichePartie : [Joueur] x [Carte?] -> String
// Précondition: Les grilles doivent être valides, et les cartes de la défausse doivent exister
public func affichePartie(_ grilles : [Joueur],_ defausse: [Carte?]) -> String{
    let grillesSplit = afficherGrillesCoteACote(grilles).split(separator: "\n")
    let defausseSplit = afficheDefausse(defausse).split(separator: "\n")
    var str = ""
    //on a la taille du terminal donc on affiche le jeu au centre.
    if let ts: (columns: Int, rows: Int) = getTerminalSize(){
        for i in 0..<grillesSplit.count{
            str += String(repeating: " ", count: ts.columns / 2 - grillesSplit[0].count / 2 - defausseSplit[0].count / 2 ) + grillesSplit[i] 
            if i>=grillesSplit.count-defausseSplit.count{
                str += defausseSplit[i-grillesSplit.count+defausseSplit.count]
            }

            str += "\n"
        }
        return str
    }else{
        for i in 0..<grillesSplit.count{
            str += grillesSplit[i] 
            if i>=grillesSplit.count-defausseSplit.count{
                str += defausseSplit[i-grillesSplit.count+defausseSplit.count]
            }
            str += "\n"
        }
        return str
    }
}

// afficheChoixPossible(c) affiche les sens possible s pour pousser la carte
// affichePartie : [Sens] -> String
public func afficheChoixPossible(_ choix:[Sens]) -> String{
    var s: String = ""
    for i: Sens in choix{
        s += "- \(i)" + "\n"
    }
    return s
}

