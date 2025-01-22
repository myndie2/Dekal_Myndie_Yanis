// Le type Paquet représente un ensemble de cartes dans une partie de jeu
// Il gère sa création, son mélange, la distribution et la pioche 

public struct Paquet : PaquetProtocol, CustomStringConvertible{

// ------------------------Fonctions d'accès - propriété--------------------------

    // cartes(p) représente le paquet de cartes
    // cartes : Paquet -> [Carte]
    // PréCondition : le paquet p doit être valide et contenir des cartes
<<<<<<< Sources/dekalLib/Models/paquet.swift
    var cartes : [Carte] 
=======
    private var cartes : [Carte]
>>>>>>> Sources/dekalLib/Models/paquet.swift

    // cartesPosees(p) retourne le nombre de cartes posées
    // cartesPosees : Paquet -> Int
    // PréCondition : le paquet p est préalablement initialisé
    static var cartesPosees : Int = 0  

    // cartesDefaussees(p) retourne le nombre de cartes défaussées
    // cartesDefaussees : Paquet -> Int
    // PréCondition : le paquet p est initialisé
    static var cartesDefaussees : Int = 0  

    // cartesRetournees(p) retourne le nombre de cartes retournées
    // cartesRetournees : Paquet -> Int
    // PréCondition : le paquet p est initialisé 
    static var cartesRetournees : Int = 0 

    // affiche(p) retourne une chaîne représentant l'état actuel des cartes dans le paquet
    // affiche : Paquet -> String
    // PréCondition : le paquet p est initialisé
    public var description:String { 
        // initialisation d'une chaine qui contiendra l'affichage des cartes
        var string: String = ""
        for i: Int in 0..<self.cartes.count{
                // ajout de l'affichage des cartes
                string += String(self.cartes[i].numeroCarte) + " "
            }
            // ajout d'une ligne à la fin 
            string += "\n"
        return string
    }

// --------------------------Fonction de création--------------------------

    // init(typePartie) crée un paquet de cartes basé sur le type de partie
    // init : TypePartie -> Paquet
    // PréCondition : typePartie doit être un des cas valides de TypePartie
    // PostCondition : le paquet est initialisé avec le nombre correct de cartes pour le type de partie donné
    public init(in typePartie: TypePartie) {  
        switch typePartie {
            case .SIMPLIFIEE: 
                // création un paquet de 30 cartes initialisées à 1
                cartes = [Carte](repeating: Carte(in: 1), count: 30)
                for i : Int in 1..<cartes.count {
                    // on donne à chaque carte un numéro de 1 à 10 de manière cyclique
                    self.cartes[i] = Carte(in: i%10+1)
                }
            case .STANDARD: 
                // création un paquet de 60 cartes initialisées à 1
                cartes = [Carte](repeating: Carte(in: 1), count: 60)
                for i : Int in 1..<cartes.count {
                    // on donne à chaque carte un numéro de 1 à 10 de manière cyclique
                    self.cartes[i] = Carte(in: i%10+1)
                }
            case .COMPLETE:
                // création un paquet de 100 cartes initialisées à 1
                cartes = [Carte](repeating: Carte(in: 1), count: 100)
                for i : Int in 1..<cartes.count {
                    // on donne à chaque carte un numéro de 1 à 10 de manière cyclique
                    self.cartes[i] = Carte(in: i%10+1)
                }
            case .AMELIOREE:
                // création un paquet de 100 cartes initialisées à 1
                cartes = [Carte](repeating: Carte(in: 1), count: 100)
                for i : Int in 1..<cartes.count {
                    // on donne à chaque carte un numéro de 1 à 10 de manière cyclique
                    self.cartes[i] = Carte(in: i%10+1)
                }
        }
    }


// --------------------------Fonctions de modifications--------------------------

    // melange(p) mélange les cartes du paquet p aléatoirement
    // melange : Paquet -> Paquet
    // PréCondition : le paquet p doit être initialisé et contenir des cartes
    public mutating func melange() {  
        // on prend une copie du paquet pour effectuer le melange
        var carteMelangees: [Carte] = cartes  
        for i: Int in 0..<carteMelangees.count { 
            // cette ligne génére une valeur aléatoire entre 0 et carteMelangees.count - i
            let randomInt: Int = Int.random(in: 0..<(carteMelangees.count - i))
            // index aléatoire de la carte à echanger avec la carte i 
            let j: Int = randomInt
            // on échange les éléments aux indices i et j  
            let variable: Carte = carteMelangees[i] 
            carteMelangees[i] = carteMelangees[j] 
            carteMelangees[j] = variable
        } 
        cartes = carteMelangees 
    }

    // distribue(p, joueur) distribue les cartes du paquet p aux joueurs
    // distribue : Paquet x [Joueur] -> Paquet
    // PréCondition : le paquet p contient des cartes et les joueurs sont prêts à recevoir les cartes
    // PostCondition : le nombre de carte et les cartes dans le paquet est mis à jour
    public mutating func distribue( joueur:  inout [Joueur])  { 
        // indice pour suivre quelle carte distribuer
        var indexCarte: Int = 0
        for i: Int in 0..<joueur.count {
            // parcourt les lignes du plateau du joueur  
            for ligne: Int in 0..<joueur[i].plateauJoueur.taille {  
                // parcourt les colonnes du plateau du joueur
                for colonne: Int in 0..<joueur[i].plateauJoueur.taille { 
                    // on pose la carte du paquet sur le plateau du joeur
                    joueur[i].plateauJoueur.setCarte(ligne:ligne,colonne:colonne,carte:cartes[indexCarte].pose(in: joueur[i])) 
                    // on passe à la carte suivantedu paquet
                    indexCarte = indexCarte + 1
                }
            }
        }
    }

    // pioche(p, joueur) fait piocher une carte du paquet p au joueur
    // pioche : Paquet x Joueur -> Carte
    // PréCondition : le paquet p contient des cartes et le joueur est prêt à en piocher une
    // PostCondition : une carte est retirée du paquet, donnée au joueur, et le paquet est modifié
    public mutating func pioche(in Joueur: Joueur) -> Carte { 
            let j: Int = Paquet.cartesPosees 
            if j < cartes.count {
                // on donne la carte au joueur et on la pose
                cartes[j] = cartes[j].pose(in: Joueur)
            }
        return cartes[j]
        }

}

