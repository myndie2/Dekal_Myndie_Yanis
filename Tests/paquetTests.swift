/*
Le code ici n'est pas fait pour être executé.
Il s'agit de code déja exécuté pour réaliser les tests de chaque fonctions de chaque classe.
On vérifie chaque méthode.
*/
    
// Test de la fonction affiche
    var p3: PaquetProtocol = Paquet(in: .SIMPLIFIEE) 
    print(p3.affiche())

// Test de la fonction mélange
    var p3: PaquetProtocol = Paquet(in: .SIMPLIFIEE) 
    p3.melange()
    print(p3.affiche())
    p3.melange() 
    print(p3.affiche())


