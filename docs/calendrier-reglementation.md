# Calendrier biologique et réglementaire — règles de conception

## Ne jamais confondre activité et autorisation
Le calendrier Piscato doit afficher deux informations indépendantes :
- **Activité biologique estimée** : période où l'espèce peut être plus ou moins active, selon température, reproduction, nourriture, débit, habitat et conditions du jour.
- **Statut réglementaire** : pêche autorisée, période de fermeture connue, ou vérification locale nécessaire.

Une activité biologique favorable ne signifie jamais que la pêche est légalement ouverte.

## Cadre réglementaire national vérifié
Sources officielles consultées le 5 décembre 2026 :
- Service-Public, « Pêche de loisir à la ligne en eau douce » : https://www.service-public.gouv.fr/particuliers/vosdroits/F2117
- Code de l'environnement, articles R436-6 à R436-8 : https://www.legifrance.gouv.fr/codes/section_lc/LEGITEXT000006074220/LEGISCTA000006188897/

Repères généraux :
- En 1re catégorie, l'ouverture générale va du deuxième samedi de mars au troisième dimanche de septembre inclus, avec exceptions et possibilités d'adaptations préfectorales.
- En 1re catégorie, le brochet capturé pendant la période de protection prévue par l'article R436-6 doit être immédiatement remis à l'eau.
- En 2e catégorie, la pêche du brochet est en principe ouverte du 1er janvier au dernier dimanche de janvier, puis du dernier samedi d'avril au 31 décembre inclus.
- En 2e catégorie, les salmonidés et les espèces visées par l'article R436-7 suivent des règles spécifiques.
- L'article R436-8 permet au préfet d'interdire la pêche d'espèces sur certains secteurs et périodes.

Ces repères ne suffisent pas à déterminer le droit de pêcher sur un poste précis. Les arrêtés départementaux peuvent modifier les dates, les tailles, les quotas, le no-kill et les techniques autorisées. Exemple de variation départementale : arrêté 2026 de l'Allier, https://www.federation-peche-allier.fr/wp-content/uploads/2025/12/Arrete-reglementation-peche-2026.pdf

## Conséquence produit
Tant que le département, le cours d'eau/plan d'eau, la catégorie piscicole et l'arrêté applicable ne sont pas connus, afficher :
**« Réglementation locale à vérifier — ne pas considérer cette espèce comme ouverte sur la seule base du calendrier biologique. »**

Ne jamais coder une ouverture légale universelle pour sandre, perche, black-bass, silure, chevesne ou aspe à partir d'une simple saison. Ne pas déduire la légalité d'une technique ou d'un leurre de l'activité du poisson.

## Étape requise pour un calendrier réellement fiable
Collecter le département et les lieux de pêche utilisés par l'utilisateur, puis relier chaque lieu à sa catégorie et à l'arrêté préfectoral annuel officiel. Le département estimé par géolocalisation ne doit pas être pris comme une preuve du lieu de pêche.
