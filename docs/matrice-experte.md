# Spécification de la matrice experte Piscato

## Objectif
La matrice saisonnière existante (72 plans de base) est un point de départ. La version experte devra sélectionner et ajuster une stratégie en croisant plusieurs dimensions, sans prétendre qu'une saison suffit à prédire l'activité des poissons.

## Dimensions d'entrée
1. Espèce ciblée (les neuf espèces officielles).
2. Saison et mois.
3. Température de l'eau (valeur mesurée, estimée ou inconnue — distinguer les trois).
4. Milieu : rivière, fleuve, lac, retenue, étang, canal, ruisseau.
5. Poste : bordure, herbier, bois noyé, haut-fond, cassure, fosse, radier, veine de courant, pile, zone ombragée, pleine eau.
6. Profondeur recherchée et couche d'eau.
7. Courant et débit (nul, faible, modéré, fort, variable).
8. Clarté de l'eau (claire, légèrement teintée, teintée, très trouble).
9. Fourrage observé et taille approximative des proies.
10. Activité constatée (chasses, suivis, poissons actifs, aucune activité).
11. Luminosité (aube, jour, crépuscule, nuit autorisée selon réglementation).
12. Vent (direction, vitesse, exposition et rive abritée).
13. Pression atmosphérique et tendance, uniquement si la donnée est disponible et datée.
14. Depuis le bord ou en bateau.

## Format obligatoire de chaque recommandation
- Plan A : approche principale, famille et type précis de leurre, montage, taille indicative, poids indicatif ou méthode de calcul du poids, coloris de départ, couche/profondeur, poste, animation et vitesse.
- Plan B : approche réellement différente (famille, vibration, vitesse ou couche différente), pas une simple couleur alternative.
- Pourquoi : relation explicite entre conditions et choix technique, formulée comme une hypothèse et non une certitude.
- Signaux favorables et limites : situations où le choix est pertinent et celles où il devient moins adapté.
- Déclencheur : observation ou absence de réponse qui motive le changement.
- Variante bord/bateau lorsque cela modifie réellement l'approche.
- Espèce et leurre reliés aux fiches Wiki correspondantes.

## Principes de sélection
- Ne pas attribuer une couleur universelle à une espèce ou à une saison. Utiliser la clarté, la luminosité et le fourrage pour proposer un point de départ.
- Ne pas proposer un grammage fixe sans profondeur, courant et taille du leurre. Donner une plage ou une règle de choix et afficher « à ajuster » lorsque les données manquent.
- Ne pas présenter la pression atmosphérique comme une cause déterministe de l'activité.
- Une température inconnue ne doit jamais être inventée.
- Si l'espèce n'est pas légalement pêchable sur le lieu/date, ne pas afficher de stratégie de capture ciblée.
- Toutes les propositions restent strictement en pêche aux leurres artificiels.

## Tests d'acceptation
- Les neuf espèces sont disponibles dans chaque sélecteur concerné.
- Les deux espèces de truites sont séparées pour les nouvelles sélections.
- Les anciennes captures libellées « Truite » sont conservées sans migration destructive.
- Chaque combinaison espèce/saison affiche deux plans.
- Plan A et Plan B diffèrent réellement.
- Les liens de chaque plan ouvrent la bonne fiche espèce et le bon leurre, avec retour possible.
- Le calendrier sépare activité biologique et statut légal.
- Les fiches restent utilisables sur petit écran.
- Aucune opération ne modifie les données Supabase, les postes GPS, les captures, les photos ou la synchronisation.
