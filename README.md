# **Projet Piscine IG3 : Jeu Dekal** 

## **Introduction**
Ce projet vise à développer une version numérique du jeu de société **Dekal**, en langage Swift, dans le cadre de la formation IG3 à Polytech Montpellier. Ce README fournit un guide pour comprendre les règles du jeu, suivre le développement, et exécuter le programme.

## **Règles du jeu**
Consultez les règles officielles:  
[Règles du jeu en ligne](https://www.gigamic.com/index.php?controller=attachment&id_attachment=500)

#### **Résumé des règles :** 

#### 1. **Mise en place :**
   - Chaque joueur reçoit **16 cartes face cachée**, qu’il dispose en une grille de **4×4** devant lui.

#### 2. **Déroulement des tours :** 
   - **Choix des cartes :**  
     À chaque tour, tous les joueurs choisissent simultanément une carte face cachée de leur grille et la placent au centre de la table.  
   - **Révélation :**  
     Une fois toutes les cartes placées, elles sont retournées pour révéler leurs valeurs.  
   - **Premier Joueur :**  
     Le joueur avec la carte de plus petite valeur devient le **Premier Joueur** pour ce tour.  
   - **Placement des cartes :**  
     Les joueurs choisissent ensuite une carte du centre et la placent dans leur grille en **décalant une ligne ou une colonne**.

#### 3. **Règles d'annulation :**  
   - Les cartes **adjacentes orthogonalement** (horizontalement ou verticalement) de même valeur s'annulent à la fin du jeu.  
     Ces cartes ne sont pas comptabilisées dans le score final.

#### 4. **Fin de la partie :**  
   - Le jeu se termine après **16 tours**, lorsque toutes les cartes ont été jouées.  
   - Chaque joueur additionne les valeurs des cartes restantes dans sa grille.  
   - **Le joueur avec le score le plus bas gagne.**

## **Installation**
  Installez [Swift](https://www.swift.org/install/) sur votre pc.
  Téléchargez la release que vous souhaitez et lancer la commande dans le dossier extrait :
  ```swift
  swift run [dekalSimplifiee|dekalStandard|dekalComplete|dekalAmelioree]
  ```   
  **ou**

  Téléchargez les executables directement sur les releases et jouez !


## **Déroulement du jeu** 
Lancez le programme en écrivant "swift run {plusieurs choix}". Les différents choix sont dekalSimplifiee, dekalStandard, dekalComplete et dekalAmelioree. 

Suivez les instructions affichées à l’écran pour : 
* Configurer le nombre de joueurs 
* Effectuer les actions de jeu (choix et placement des cartes) 

#### **Choix de la carte :**
Lorsque vous êtes invité à entrer la ligne ou la colonne de la carte que vous souhaitez choisir, gardez à l'esprit que les indices commencent à **0** et non à **1**. 

#### **Choix du sens de déplacement de la carte :**
Lorsqu'il vous est demandé de choisir le sens dans lequel vous souhaitez pousser votre carte, vous devez entrer le mot correspondant en **minuscules**. 

Le programme calcule automatiquement les scores à la fin de la partie et affiche le vainqueur.

## **Étapes de développement**
Le projet est réalisé en plusieurs versions progressives pour intégrer les différentes fonctionnalités.

#### **1. Première étape : version simplifiée**
- **Plateau :** 3×3.
- **Joueurs :** 2.
- **Cartes :** Nombres de 1 à 10, en triple exemplaire.
- **Objectif :** Implémenter les règles de base et vérifier la validité des coups.

> [Version Simplifiée](https://gitlab.polytech.umontpellier.fr/yanis.niaussat/dekal-myndie_yanis/-/releases/v1.0.4hf)

#### **2. Deuxième étape : version standard**
- **Plateau :** 4×4.
- **Joueurs :** 2.
- **Cartes :** 6 exemplaires par valeur.

> [Version Standard](https://gitlab.polytech.umontpellier.fr/yanis.niaussat/dekal-myndie_yanis/-/releases/v1.1.1hf)

#### **3. Troisième étape : version complète**
- **Plateau :** Toujours 4×4.
- **Joueurs :** 2 à 4.
- **Cartes :** 10 exemplaires par valeur.

> [Version Complète](https://gitlab.polytech.umontpellier.fr/yanis.niaussat/dekal-myndie_yanis/-/releases/v1.2.0)

#### **4. Quatrième étape : version améliorée**
- Ajout de l'affichage des coups possibles.
- Adaptation dynamique du nombre de cartes en fonction des joueurs :
  - 10 exemplaires pour 4 joueurs.
  - 8 pour 3 joueurs.
  - 6 pour 2 joueurs.

> [Version Améliorée](https://gitlab.polytech.umontpellier.fr/yanis.niaussat/dekal-myndie_yanis/-/releases/v2.0.0)

## **Architecture du code**
Pour une documentation technique complète, consultez:
[Spécifications fonctionnelles](https://gitlab.polytech.umontpellier.fr/yanis.niaussat/dekal-myndie_yanis/-/wikis/Sp%C3%A9cification-fonctionnelle)

#### **Organisation des fichiers :**
Le projet est structuré de la manière suivante :
- **Source** : 
  - `dekal` qui inclut la fonction `main`. 
  - `dekalLib` contient deux sous-répertoires :
    - **models** : Ce dossier regroupe tous les types utilisés dans le projet.
    - **utilities** : Ce répertoire inclut un fichier `interface` et contient également les différentes énumérations utilisées dans le projet.

- **Test** : 
  - Le répertoire `test` est situé au même niveau que `source` et contient des fichiers de test dédiés à chaque fonction présente dans le projet. 

## **Organisation du projet**
Pour suivre la progression, reportez-vous à :   [Déroulement du projet](https://gitlab.polytech.umontpellier.fr/yanis.niaussat/dekal-myndie_yanis/-/wikis/D%C3%A9roulement-du-projet)

## **Auteurs**
* NIAUSSAT Yanis
* FERRANDEZ Myndie
