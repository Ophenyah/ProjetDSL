# Langage de description de jeux

## Ludii

-Grand expressivité (permet de décrire beaucoup de jeux), très générique

-un peu trop pour ce projet, on veut quelque chose dédié aux variantes du shogi, un peu trop lourd pour ca

-Au vu de la vitesse de simulation sur le site, ne sera pas adapté pour un Taikyoku avec des centaines de pieces


## GDL


orienté prog logique, donc assez verbeux, pas forcément facile à utiliser et a rendre modulable, qui est le but du projet


# Rendus de jeu

## Lishogi


Version shogi de lichess, faisable en typescript

limité a la variante classique 2 joueurs

# Formats et protocols

## Notation occidentale des coups

Inspiré de la notation algébrique des échecs

piece 	(origin) 	movement 	destination 	(promotion)

Origine pour l'ambiguité si elle existe, promotion si la piece est promue

S72x83+ -> Général d'argent en colonne 7 ligne 2, capture en colonne 8 ligne 3 et effectue une promotion

"-" pour déplacement, "*" pour un laché

Bonne base pour représenter un mouvement, on peut ajouter d'autre champs, pour d'autres dimensions/autres lettres pour différentes tuiles..


## SFEN pour l'état du plateau

inspiré de FEN des echecs, ajoue la main des joueurs et le numéro de coup


 lnsgkgsnl/1r5b1/ppppppppp/9/9/9/PPPPPPPPP/1B5R1/LNSGKGSNL b - 1 

  Majuscule = joueur, nombre = k vides, / lignes 


    On peut facilement imagine ajouter d'autre dimensions :

    Space shogi //
    5D :  tableau avec qqchose comme [ (id , plateau, parent, enfants ) ] (étudier quelle structure de graph sera la plus pratique)
    4joueurs : Passer de majuscule/minuscule a un systeme d'indice, plus lourd mais necessaire.
    Taikyoku : Potentiellement "trop" de tuiles, pourquoi pas, si on a pieces abc, ecrire Abc, premiere en majuscule pour différentier
    Dice : on ajoute le dé

## universal shogi interface

Protocol pour la communication entre un moteur de jeu et un GUI 
Mélange SFEN et notation algébrique

Limité au shogi "classique", avec comme seules diff les tailles de plateau/pieces


# Conclusion

Aucun outil ne couvre toutes les variantes visées.


Il existe des outils très génériques : ils ne permettent pas de facilement décrire le shogi, sont lourd pour notre but, pas assez spécifique au domaine. 


Les DSL et moteur basé sur les échecs sont une bonne piste, c'est ce qu'utilise lishogi par exemple, mais ne permettent pas d'aller plus loin dans toutes les variantes que l'ont veut. Le système de parachutage est déjà assez incongru, il parait encore plus dure d'établir plus de variantes,  sans devoir introduire encore plus de lourdeur, et de pousser les outils déjà existant à bout.

Enfin, il existe des notations et moteurs de shogi, qui fonctionnent très bien pour ce jeu uniquement, et quelques variantes simple (taille et disposition du plateau), mais ne permettent pas d'aller plus loin. Il serait certainement possible, de modifier ceux-ci pour permettre d'exprimer toute la variabilité que l'on veut, mais au prix d'un immense travail de réécriture des outils deja existants, qui sont d'ailleurs rarement en typescript.


Il y a donc de la place pour un DSL dédié spécifiquement aux variantes du Shogi, assez specialisé pour developper facilement plus d'outil autour en typescript, mais assez large tel qu'il n'existe pas deja d'outil pour ca.

