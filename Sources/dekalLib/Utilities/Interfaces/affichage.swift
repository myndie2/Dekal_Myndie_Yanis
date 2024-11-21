func afficherGrillesCoteACote(_ grilles : [JoueurProtocol]) {
    var splitGrilles : [[Substring]] = [[Substring]](repeating: [], count: grilles.count)
    for i in 0..<splitGrilles.count{
        splitGrilles[i] = grilles[i].affiche().split(separator: "\n")
    }
    for i in 0..<splitGrilles[0].count{ 
        var ligne = ""
        for grille in splitGrilles {
            ligne += grille[i]
        }
        print(ligne)
    }
}