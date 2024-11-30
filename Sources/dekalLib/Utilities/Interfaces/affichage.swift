public func afficherGrillesCoteACote(_ grilles : [Joueur])-> String {
    var str = ""
    var splitGrilles : [[Substring]] = [[Substring]](repeating: [], count: grilles.count)
    for i in 0..<splitGrilles.count{
        splitGrilles[i] = grilles[i].affiche().split(separator: "\n")
    }
    for i in 0..<splitGrilles[0].count{ 
        var ligne = ""
        for grille in splitGrilles {
            ligne += grille[i] + " "
        }
        str += ligne + "\n"
    }
    return str
}

public func afficheDefausse(_ defausse:[Carte?])-> String{
    var str = ""

    // Bordure supérieure
    let bordureHaut = "╭" + [String](repeating:String(repeating: "─", count: 3),count:defausse.count).joined(separator: "┬") + "╮"
    str += bordureHaut + "\n"

    

    for i in defausse {
        // Afficher la ligne de tableau
        if i != nil {
            str += "│" + i!.affiche() 
        }else{
            str += "│" + "   "
        }
        
        // Bordures de séparation entre les lignes
    }
    str += "│\n"
    // Bordure inférieure
    let bordureBas = "╰" + [String](repeating:String(repeating: "─", count: 3),count:defausse.count).joined(separator: "┴") + "╯"
    
    return str + bordureBas
}

public func affichePartie(_ grilles : [Joueur],_ defausse: [Carte?]) -> String{
    let grillesSplit = afficherGrillesCoteACote(grilles).split(separator: "\n")
    let defausseSplit = afficheDefausse(defausse).split(separator: "\n")

    var str = ""
    for i in 0..<grillesSplit.count{
        str += grillesSplit[i] 
        if i>=grillesSplit.count-defausseSplit.count{
            str += defausseSplit[i-grillesSplit.count+defausseSplit.count]
        }
        str += "\n"
    }
    return str
}
