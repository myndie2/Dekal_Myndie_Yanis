// Le type Joueur représente un participant à une partie de jeu, celui-ci est doté d'un identifiant unique,
// d'un plateau personnel, d'un nom, d'un score ainsi que de fonctionnalités pour suivre et gérer ses actions pendant le jeu

public struct Joueur: JoueurProtocol {

// ------------------------Fonctions d'accès - propriété--------------------------

    // variable statique pour compter le nombre de joueurs créés
    static var NombreJoueurCree : Int = 0 

    // nomJoueur(j) retourne le nom du joueur j
    // nomJoueur : Joueur -> String
    // Précondition: Doit être une chaîne valide
    public var nomJoueur: String 

    // numeroJoueur(j) retourne le numéro associé au joueur j
    // numeroJoueur : Joueur -> Int
    // Précondition: Généré automatiquement et unique pour chaque joueur
    public let numeroJoueur: Int        

    // plateauJoueur(j) retourne le plateau associé au joueur j
    // plateauJoueur : Joueur -> Plateau
    // Précondition: Initialisé en fonction du type de partie                      
    public var plateauJoueur: Plateau  

    // scoreJoueur(j) retourne le score du joueur j
    // scoreJoueur : Joueur -> Int
    // Précondition: calculé en fonction des points sur le plateau
    public var scoreJoueur: Int { return self.plateauJoueur.calculPointPlateau }  

    // choixJoueur(j) retourne le choix du joueur j
    // choixJoueur : Joueur -> (Int, Int)
    public var choixJoueur: (Int, Int) 

    // affiche(j) affiche une représentation textuelle du joueur j
    // affiche : Joueur -> String
    public var affiche: String {
        var str: String
        // calcul des espaces à ajouter avant et après le nom pour centrer le nom du joueur
        str = String(repeating: " ", count: plateauJoueur.affiche.count/(2*plateauJoueur.tableau.count+1) / 2 - self.nomJoueur.count / 2)
        // ajout du nom du joueur centré dans la chaîne
        str += self.nomJoueur
        // ajout d'espaces après le nom pour compléter le centrage
        str += String(repeating: " ", count: plateauJoueur.affiche.count/(2*plateauJoueur.tableau.count+1) / 2 - self.nomJoueur.count / 2) + "\n"
        // affichage du plateau du joueur sous le nom du joueur
        str += self.plateauJoueur.affiche
        return str
    }
    

// ----------------------------Fonction de création------------------------------

    // init(n, t) crée un joueur avec un nom n et un plateau en fonction du type de partie t
    // init : String x TypePartie -> Joueur
    // PostCondition: Le joueur est initialisé avec un plateau vide 
    public init(in nom: String,in typePartie:TypePartie) {
        // incrémentation du compteurs de joueurs 
        Joueur.NombreJoueurCree += 1 
        self.numeroJoueur = Joueur.NombreJoueurCree
        self.nomJoueur = nom 
        // configuration du plateau selon le type de la partie
        switch typePartie{
            case .SIMPLIFIEE:
                self.plateauJoueur = Plateau(in:3) 
            case .STANDARD,.COMPLETE,.AMELIOREE:
                self.plateauJoueur = Plateau(in:4)
        }
        // initialisation du choix du joueur
        self.choixJoueur = (0,0)
    }

// --------------------------Fonctions de modifications--------------------------

    // defausse(j, l, c) défausse la carte située aux indices (l, c) du plateau du joueur j. l = ligne, c = colonne                         
    // defausse : Joueur x Int x Int -> Carte 
    // Précondition: 0 <= l, c < plateauJoueur.tableau.count
    //               La carte à défausser doit exister
    public mutating func defausse(in ligne: Int, in colonne: Int) -> Carte {
        // mise à jour du choix de la ligne et de la colonne
        self.choixJoueur = (ligne,colonne)
        // on retire la carte du plateau
        self.plateauJoueur.defausseCarte(ligne: ligne, colonne: colonne)
        // on retourne la carte defaussee
        return self.plateauJoueur.tableau[ligne][colonne]
    } 

    // pousse(j, c, s) pousse une carte c dans le sens s sur le plateau du joueur j
    // pousse : Joueur x Carte x Sens -> Joueur
    public mutating func pousse(in choix:Carte,in sens:Sens){
        // apelle la méthode pousse de Plateau pour insérer la carte et déplacer les autres cartes
        self.plateauJoueur.pousse(in: choix, in: self.choixJoueur.0, in: self.choixJoueur.1, in: sens)
    }

}


// ---------------------------------Extension---------------------------------

// Fonctions pour comparer deux joueurs en fonction de leur score
// override du protocol Comparable
extension Joueur : Comparable{
    // retourne true si le score de lhs est strictement inférieur à celui de rhs
    public static func < (lhs: Joueur,rhs:Joueur) -> Bool {
        return lhs.scoreJoueur < rhs.scoreJoueur
    } 
    // retourne true si le score des deux joueurs sont identiques
    public static func == (lhs: Joueur,rhs:Joueur) -> Bool {
        return lhs.scoreJoueur == rhs.scoreJoueur
    }
    // retourne true si le score de lhs est strictement supérieur à celui de rhs
    public static func > (lhs: Joueur,rhs:Joueur) -> Bool {
        return lhs.scoreJoueur > rhs.scoreJoueur
    }      
}