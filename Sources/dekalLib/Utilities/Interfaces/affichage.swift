public func afficherGrillesCoteACote(_ grilles : [Joueur])-> String {
    var str = ""
    var splitGrilles : [[Substring]] = [[Substring]](repeating: [], count: grilles.count)
    for i in 0..<splitGrilles.count{
        splitGrilles[i] = grilles[i].affiche.split(separator: "\n")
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

    var bordureHaut = "╭"
    var centre = ""
    var bordureBas = "╰"
    for i in 0..<defausse.count {
        // Afficher la ligne de tableau
        if defausse[i] != nil {
            bordureHaut += String(repeating: "─", count: defausse[i]!.affiche.count)
            centre += "│" + defausse[i]!.affiche
            bordureBas += String(repeating: "─", count: defausse[i]!.affiche.count)
        }else{
            bordureHaut += String(repeating: "─", count: 3)
            centre += "│" + "   "
            bordureBas += String(repeating: "─", count: 3)
            
        }   
        // Bordures de séparation entre les lignes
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

public func afficheChoixPossible(_ choix:[Sens]) -> String{
    var s: String = ""
    for i: Sens in choix{
        s += "- \(i)" + "\n"
    }
    return s
}

