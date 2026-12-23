# Touché-Coulé — atelier XML et XSD
Ouvre ce dossier dans VS Code et installe XML de Red Hat. Ouvre xml/partielle.xml puis le panneau Problèmes. Remplace A par K dans la première case, observe le diagnostic puis annule. Le lien relatif vers xsd/grille.xsd doit rester intact.

## Structure partagée

Les bateaux sont placés directement sous `grille`. Les coordonnées utilisent `col` (A à J) et `lig` (1 à 10). Après le dernier bateau, la liste `tirs` est obligatoire, même vide. Une grille sans bateau ni tir s’écrit `<grille><tirs/></grille>`.

- Cases des bateaux — `/grille/bateau/case`
- Tirs adverses — `/grille/tirs/tir`

Chaque bateau possède un identifiant unique. Le XSD interdit de répéter une case du même bateau. Il accepte les superpositions entre bateaux pour permettre à la XSLT de les signaler. Plusieurs tirs sur une case occupée ne détruisent qu’une case. Chaque tir à l’eau compte pour un coup.

## Vérifier le schéma

Depuis la racine du dépôt, la première commande doit réussir et la seconde signaler une colonne invalide.

```sh
xmllint --noout --schema xsd/grille.xsd xml/en-cours.xml
xmllint --noout --schema xsd/grille.xsd erreurs-xsd/colonne.xml
```

## Intégration XSLT 1.0

Cette branche fournit `xslt/principal.xsl`. Pour lancer la transformation, il faut aussi intégrer les deux modules du groupe dans le même dossier.

- `validation.xsl` fournit les modèles nommés `est-valide` et `erreurs`. Le premier renvoie `oui` ou `non` dans le contexte de `grille`. Le second produit les messages en éléments SVG `text`.
- `affichage.xsl` définit la règle `match="grille" mode="affichage"`. Elle reçoit le paramètre texte `valide`, produit le SVG et appelle `erreurs` si la valeur est `non`.

Après intégration, exécuter la commande suivante.

```sh
xsltproc -o en-cours.svg xslt/principal.xsl xml/en-cours.xml
```

## Résultats attendus

Les 17 fichiers de `xml/` respectent le schéma. La transformation vérifie ensuite les règles du jeu.

| Fichier | Résultat attendu |
|---|---|
| presque-fin | Neuf navires coulés, B10 touché, partie en cours |
| tir-repete | Deux tirs à l’eau en J10 et une seule case touchée sur B1 malgré deux tirs en A1 |
| flotte-excedentaire, un-seul-manquant | Respectivement cinq et trois sous-marins |
| contacts-multiples | B9 discontinu touche B8 et B10 |
| vide, partielle | Flotte absente ou incomplète |
| debut, vertical | Flotte valide, aucun tir. Dans vertical, B2 va de J8 à J10 |
| en-cours | B1 touché en A1, B8 coulé en A7 et B7, deux tirs à l’eau en J9 et F4 |
| fin | Dix bateaux coulés, deux tirs à l’eau, partie terminée |
| contact | B1 en F1 touche B2 en G1 |
| diagonale | B8 en C8 touche B9 en D7 en diagonale |
| superposition | B1 et B2 partagent F1 |
| non-aligne | B8 occupe A7 et B8 en diagonale |
| discontinu | B8 occupe A9 et C9 avec un trou en B9 |
| taille | B2 a deux cases au lieu de trois |

Les fichiers de erreurs-xsd sont volontairement rejetés. Chaque nom indique le défaut à corriger. Les garder séparés des entrées XSLT.
