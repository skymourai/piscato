# Piscato — version avec carnets privés

Cette version conserve l'interface HTML d'origine et ajoute une connexion Google, une synchronisation Supabase par utilisateur et une installation PWA.

## Publication

1. Fais une copie de sécurité du dépôt GitHub actuel.
2. Remplace les fichiers du dépôt `skymourai/piscato` par le contenu de ce dossier (ou pousse ce dossier sur une branche de test d'abord).
3. Dans GitHub → Settings → Pages, choisis **GitHub Actions** comme source de publication.
4. Vérifie que le workflow `Deploy Piscato to GitHub Pages` termine avec succès.
5. Dans Supabase → Authentication → URL Configuration, conserve l'URL de retour autorisée `https://skymourai.github.io/piscato/`.

## Configuration

`config.js` contient uniquement la Project URL et la clé publishable. Ce sont des paramètres publics côté navigateur. Ne jamais mettre une clé `service_role` ou `secret` dans ce dépôt.

## Données privées

Les tables `piscato_spots`, `piscato_catches` et `piscato_settings` doivent exister avec RLS activé et des politiques limitées à `auth.uid()`. Le bucket `piscato-private` doit rester privé. Les photos de prises sont transférées dans ce bucket, sous un dossier correspondant à l'UID du compte.

## Migration des données existantes

Au premier démarrage connecté, Piscato tente de reprendre les clés historiques `cp_spots` et `cp_prises` du stockage local de l'ancien site, une seule fois dans ce navigateur. Si tu utilises un autre appareil/navigateur, connecte-toi puis utilise **Importer une sauvegarde** pour importer le fichier JSON exporté. N'intègre jamais le fichier de sauvegarde avec tes coordonnées GPS dans le dépôt public GitHub.

## PWA et mises à jour

Le service worker vérifie périodiquement les nouvelles versions et recharge l'application lorsqu'un nouveau contrôleur est activé. Les données sont stockées séparément dans Supabase et ne sont pas supprimées par une mise à jour du code.


### Correctif affichage photo entier
Les photos de la liste et de la fiche prise utilisent maintenant `object-fit: contain` : aucune partie de l’image n’est coupée à l’affichage. La photo conserve ses proportions et son orientation.
