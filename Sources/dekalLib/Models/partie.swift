// Le type Partie modélise une partie de jeu, en suivant les manches, les joueurs et la défausse
// Il gère la progression du jeu et retourne le nom du joueur gagnant

struct Partie {

// ------------------------Fonctions d'accès - propriété--------------------------

    // nombreTour(p) retourne le nombre total de tours joués dans la partie p
    // nombreTour : Partie -> Int
    // Précondition: nombreTour >= 0
    var nombreTour : Int 

    // nombreManche(p) retourne le nombre total de manches dans la partie p
    // nombreManche : Partie -> Int
    // Précondition: nombreManche >= 1
    var nombreManche : Int 

    // nombreTourActuel(p) retourne le numéro du tour actuel dans la partie p
    // nombreTourActuel : Partie -> Int
    // Précondition: nombreTourActuel >= 0
    var nombreTourActuel : Int 

    // nombreMancheActuel(p) retourne le numéro de la manche actuelle dans la partie p
    // nombreMancheActuel : Partie -> Int
    // Précondition: nombreMancheActuel >= 1
    var nombreMancheActuel : Int 

    // joueurs(p) retourne la liste des joueurs dans l'ordre de jeu
    // joueurs : Partie -> [JoueurProtocol]
    // Précondition: joueurs.count >= 2 
    var joueurs : [JoueurProtocol]

    // defausse(p) retourne la liste des cartes défaussées
    // defausse : Partie -> [CarteProtocol?]
    // Précondition: défausse.count == joueurs.count
    var defausse : [CarteProcotol?] 

    // typePartie(p) retourne le type de la partie (SIMPLIFIEE ou STANDARD)                                                
    // typePartie : Partie -> TypePartie
    // Précondition: TypePartie doit être défini dans les options disponibles
    static var typePartie : TypePartie = .SIMPLIFIEE


// --------------------------Fonction de création--------------------------

    // init(n, t) crée une nouvelle partie avec n joueurs et un type de partie t
    // init : Int x TypePartie -> Partie 
    // Précondition: nombreJoueur >= 2
    //                typePartie doit être une valeur valide de TypePartie
    // PostCondition : nombreManche == 1
    //                 nombreMancheActuel == 1
    //                 nombreTour == 0
    //                 nombreTourActuel == 0
    //                 joueurs est initialisé avec une liste vide
    //                 defausse est initialisé avec une liste de nil, de taille nombreJoueur
    init(nombreJoueur:Int,typePartie:TypePartie) {
        self.nombreManche = 1
        self.nombreMancheActuel = 1
        self.nombreTour = 0
        self.nombreTourActuel = 0
        self.joueurs = [JoueurProtocol]()                                                              
        self.defausse = [CarteProcotol?](repeating: nil, count: nombreJoueur)
        Partie.typePartie = typePartie
    }


// --------------------------Fonctions de modifications--------------------------

    // manche(p) passe à la manche suivante dans la partie p
    // manche : Partie -> Partie
    // précondition: Une manche précédente doit être terminée
    // postCondition: nombreMancheActuel est incrémenté de 1
    //                nombreTourActuel est réinitialisé à 0
    mutating func manche(){
        nombreMancheActuel += 1
        nombreTourActuel += 1
    }  




    // resultat(p) retourne le joueur gagnant de la partie p
    // resultat : Partie -> JoueurProtocol
    // précondition: tous les joueurs doivent avoir un score calculable
    // postCondition:renvoie le joueur ayant le score minimum
    //               si plusieurs joueurs sont à égalité avec le score minimum, retourne l'un d'entre eux
    func resultat() -> JoueurProtocol {  
        // initialisation du joueur avec le score minimum                                                                      
        var min : JoueurProtocol = self.joueurs[0]
        // initialisation du compteur d'égalité
        var egalite : Int = 0
        // on parcourt la liste de joueurs pour trouver celui qui a le score minimum
        for joueur:JoueurProtocol in self.joueurs {
            // vérifie si le score du joueur actuel est inférieur au score du joueur qui avait le scoreminimum
            if joueur.plateauJoueur.calculPointPlateau < min.plateauJoueur.calculPointPlateau {
                egalite = 0
                min = joueur
            // si le score du joueur actuel est égal au score minimum
            }else if joueur.plateauJoueur.calculPointPlateau == min.plateauJoueur.calculPointPlateau {
                egalite += 1 
            }
        }
        return min
    }




















    mutating func tour(){       //                                                                                 
        
    } // au tour 1 on trie les cartes dans l'odre croissant puis on parcourant la liste de carte on obtient l'ordre de jeu.
    // si deux cartes sont identiques les deux joueur pioche une carte.
    // si le tour se fini on actualise le nombre de tour actuel.





    //                                                    
    func affiche() -> String{
        return "ok"
    }
    // un cadre avec en haut le type de la partie le nombre de manche et le nombre de tour
    // a gauche du cadre on à le joueur 1. au milieu la défausse et à droite le joueur 2.
}