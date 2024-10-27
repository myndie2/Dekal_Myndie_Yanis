import Testing
@testable import dekalLib

@Test func testPlateau() async throws{
    var plateau : PlateauProtocol = Plateau(in:4)

    print(plateau.affiche())
    print(plateau.estPlein())

    print(plateau.pousse(in: Carte(in: 7), in: 1, in: 1, in: .GAUCHE).affiche())
    print(plateau.pousse(in: Carte(in: 7), in: 1, in: 1, in: .GAUCHE).affiche())

    plateau.pousse(in: Carte(in: 5), in: 1, in: 1, in: .BAS)
    plateau.pousse(in: Carte(in: 6), in: 1, in: 1, in: .BAS)
    plateau.pousse(in: Carte(in: 2), in: 1, in: 1, in: .BAS)

    plateau.pousse(in: Carte(in: 8), in: 1, in: 1, in: .DROITE)
    plateau.pousse(in: Carte(in: 9), in: 1, in: 1, in: .DROITE)
    plateau.pousse(in: Carte(in: 9), in: 1, in: 1, in: .DROITE)

    plateau.pousse(in: Carte(in: 2), in: 1, in: 1, in: .HAUT)
    print(plateau.pousse(in: Carte(in: 2), in: 1, in: 1, in: .HAUT).affiche())

    /*
    final state should be : 
    1 2 1 1
    7 2 9 9
    1 6 1 1
    1 2 1 1

    score = 7+6+2+1 = 16
    */

    print(plateau.calculPointPlateau())

    print(plateau.estPlein())
    plateau.tableau[0][0].defausse()
    print(plateau.estPlein())

    plateau.pousse(in: Carte(in: 9), in: 0, in: 0, in: .DROITE)

    print(plateau.estPlein())
    print(plateau.affiche())
}

