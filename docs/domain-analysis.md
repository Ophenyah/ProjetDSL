
# Analyse des différents jeux

Concept principal : Jeu de plateau carré, plusieurs type de pion aux mouvements différents sans hiérarchie, un roi a capturer
Les pions peuvent etre promu, on peut récupérer les pieces adversaire, en les parachutant sur notre plateau


## Shogi

Description ludii 

Pieces move as follows: Osho(1): moves one space in any direction Hisha(1): moves any number of spaces orthogonally. Kakugyo(1): moves any number of spaces diagonally. Kinsho(2): moves one square in any direction except diagonally backwards. Ginsho (2): moves one square diagonally or one square forward orthogonally. Keima(2): moves one space forward and then one space diagonally forward. Kyosha(2): moves any number of spaces only forward or backward. Fuhyo(9): moves one space forward. Pieces are promoted when reaching the opposite third of the board. Pieces are captured when an opponent's piece moves to the space it occupies. Captured pieces are held and can re-enter the game under the control of the capturing player as their turn. The goal is to capture the other player's king. 

## Minishogi 

(plus facile pour comprendre le fichier lud)

Meme principe, plateau 5*5, 6 pièces par joueurs, la zone de promotion est uniquement la derniere ligne.


##  Taikyoku Shogi 

Même principe que le shogi normal, mais avec un plateau plus grand et *beaucoup* plus de pièces.

Montre qu'il faut avoir un "type" de piece assez customisable, qu'on peut facilement en créer de nouvelles 


## Dice Shogi

Meme plateau que le minishogi

Le mouvement des pièces dépend d'un lancé de dé, le numéro indique sur quelle colonne les pièces ont le droit d'arriver.
Dé 6 : 5 colonnes + une bonus
Facilement généralisable a N colonnes, plus difficiles pour des plateaux avec des formes différentes/plus de dimensions 

Deux dimension spatiales : Deux lancers de dé, deux "zones" autorisées?

Dimension temporel : un seul "dé" pour quel plateau peut recevoir, ou quelle colonne, ou combinaison des deux (voir trois?)

Implique l'existence d'une fonction qui indique quelles case/si une case peut etre jouée, étant donné un lancé de dé et une regles

## Yonin Shogi (pas sur ludii, seulement la variance  Yonin Seireigi )

https://en.wikipedia.org/wiki/Yonin_shogi

Shogi a 4 joueurs, Nord Est Sud Ouest
Possible aliance où le checkmate n'est pas en compte, ou 4 joueurs solos


## Space shogi (pas sur ludii)

https://en.wikipedia.org/wiki/Space_shogi

Un plateau en 3D au lieu de 2D, mais meme principe

Se pose la difficulté de la représentation du plateau, le shogi normal étant un space shogi avec [ étage1 ] ? 
Difficulté de représentation visuelle

rule-based generation pour transposer les mouvements 2D -> 3D, pour pas avoir a tout faire manuellement? (ie, manuellement Taikyoku pas réalisable )


## Shogi with time travel (pas sur ludii)

Inspiré de https://en.wikipedia.org/wiki/5D_Chess_with_Multiverse_Time_Travel


Potentiellement très fun, possibilité "d'aller dans le passé" pour créer des timelines différentes.

rule-based generation pour transposer les mouvements manuel -> time travel, pour pas avoir a tout faire manuellement? (ie, manuellement Taikyoku pas réalisable )




# Conclusion


Il semble raisonnable de considérer un plateau globament carré (modulo les dimensions), de taille variables, avec un nombe de pieces variables, pouvant etre compéltement nouvelles.

Et aussi rajouter d'éventuelles contraintes en jouant sur les coups possibles (Dice Shogi) (par exemple, un dialogue type UCI avec un moteur {movements = [ East : pe1e4\], dice = 6})

Possibilité de décrire tout jeu comme une combinaisons de variances (Shogi * size, Taikyoku, space, time travel, yonin ), et une partie faisant usage seulement d'un sous ensemble

Exemple, si on a au max pour un coup

North :  Rook e4Δ timeline1 -> e5ε timeline1-board5, dice = 5

devient, pour un shogi classique

North : Rook e4 -> e5

avec une fonction qui traduit ca comme 

North :  Rook e4α timeline0 -> e5α timeline0-board0, dice = n


avec les fonctions "allowed move" adapté en fonction de la variante en cours.