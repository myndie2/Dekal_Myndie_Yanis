struct Partie {
    var nombreTour : Int 
    var nombreManche : Int 
    var nombreTourActuel : Int 
    var nombreMancheActuel : Int 

    var joueurs : [JoueurProtocol]// liste des joueure dans l'ordre de jeux
    var defausse : [CarteProcotol?] // liste de carte

    static var typePartie : TypePartie = .SIMPLIFIEE

    init(nombreJoueur:Int,typePartie:TypePartie) {
        self.nombreManche = 1
        self.nombreMancheActuel = 1
        self.nombreTour = 0
        self.nombreTourActuel = 0
        
        self.joueurs = [JoueurProtocol]()
        self.defausse = [CarteProcotol?](repeating: nil, count: nombreJoueur)

        Partie.typePartie = typePartie
    }

    mutating func tour(){
        
    } // au tour 1 on trie les cartes dans l'odre croissant puis on parcourant la liste de carte on obtient l'ordre de jeu.
    // si deux cartes sont identiques les deux joueur pioche une carte.
    // si le tour se fini on actualise le nombre de tour actuel.

    mutating func manche(){
        nombreMancheActuel += 1
        nombreTourActuel += 1
    } // à chaque manche on réinitialise 

    func resultat() -> JoueurProtocol {
        //renvoie le joueur gagnant
        var min : JoueurProtocol = self.joueurs[0]
        var egalite : Int = 0
        for joueur:JoueurProtocol in self.joueurs {
            if joueur.plateauJoueur.calculPointPlateau() < min.plateauJoueur.calculPointPlateau() {
                egalite = 0
                min = joueur
            }else if joueur.plateauJoueur.calculPointPlateau() == min.plateauJoueur.calculPointPlateau()  {
                egalite += 1 
            }
        }
        return min
    }

    func affiche() -> String{
        return "ok"
    }
    // un cadre avec en haut le type de la partie le nombre de manche et le nombre de tour
    // a gauche du cadre on à le joueur 1. au milieu la défausse et à droite le joueur 2.
}