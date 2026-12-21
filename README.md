# Touché-Coulé — atelier XML et XSD
Ouvre ce dossier dans VS Code et installe XML de Red Hat. Ouvre xml/partielle.xml puis le panneau Problèmes. Remplace A par K dans la première case, observe le diagnostic puis annule. Le lien relatif vers xsd/grille.xsd doit rester intact.

## Conventions proposées au groupe
Une grille contient les bateaux puis les tirs. Chaque bateau a un id unique, un type et une liste de cases distinctes. Les tirs utilisent les mêmes coordonnées. Un tir représente un coup, donc plusieurs tirs sur une même case occupée ne détruisent qu’une case. Pour calculer les dégâts, compter les cases du bateau qui ont reçu au moins un tir. Comparer les lignes comme nombres.

## Résultats attendus
Tous les fichiers de xml doivent passer le XSD. Les résultats suivants sont à vérifier avec la future XSLT.

| Fichier | Résultat attendu |
|---|---|
| vide, partielle | Flotte absente ou incomplète |
| debut, vertical | Flotte valide, aucun tir. Dans vertical, B2 va de J6 à J8 |
| en-cours | B1 touché en A1, B8 coulé en A7 et B7, deux tirs à l’eau en J9 et F4 |
| fin | Dix bateaux coulés, deux tirs à l’eau, partie terminée |
| contact | B1 en F1 touche B2 en G1 |
| diagonale | B8 en C8 touche B9 en D7 en diagonale |
| superposition | B1 et B2 partagent F1 |
| discontinu | B8 occupe A9 et C9 avec un trou en B9 |
| taille | B2 a deux cases au lieu de trois |

Les fichiers de erreurs-xsd sont volontairement rejetés. Chaque nom indique le défaut à corriger. Les garder séparés des entrées XSLT.
