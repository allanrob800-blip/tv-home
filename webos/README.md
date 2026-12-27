# Horizon : un accueil façon Apple TV pour téléviseurs LG webOS

Thème pour [Clean Your TV](https://github.com/Razdva122/clean-your-tv-lg-webos), qui remplace l'accueil LG sans root.
Dock de six applications, heure, entrées HDMI et cinq paysages qui changent toutes les 12 secondes.

**État : vérifié dans l'aperçu sur ordinateur, pas encore sur un vrai téléviseur.**

## Installer

1. Photographier les réglages LG actuels (Général, Confidentialité, Écran d'accueil).
2. Activer le mode développeur LG, puis installer Clean Your TV, édition **No-root** : [guide officiel](https://github.com/Razdva122/clean-your-tv-lg-webos/blob/main/docs/INSTALL.md).
3. À l'étape **Debloat**, ne cocher que ce que l'on comprend. Une valeur d'origine illisible ne pourra pas être rétablie automatiquement.
4. Sur la TV : **Paramètres → Thèmes → Ajouter un thème → Ajouter par ID**. Saisir `https://github.com/allanrob800-blip/tv-home`, charger, puis choisir Horizon. Il faut que ce dossier soit sur la branche principale du dépôt.

Autre méthode, sans passer par GitHub : **Recevoir depuis un ordinateur** sur la TV, puis **Send to TV** dans l'aperçu du [kit de thèmes](https://github.com/Razdva122/clean-your-tv-lg-theme) (Node.js requis).

Pour ranger le dock : maintenir **OK** sur une tuile. La première ligne est le dock.

## Revenir en arrière

| Besoin | Geste |
| --- | --- |
| Sortir tout de suite | Appuyer 3 fois sur **Accueil** en 2 secondes |
| Garder l'accueil, changer d'apparence | Paramètres → Thèmes → choisir un autre thème |
| Rétablir les réglages LG | Installateur : Maintenance → Advanced → Adjust LG settings (Debloat) → valeurs enregistrées |
| Tout enlever | Installateur : **Uninstall Clean Your TV** |

Le mode développeur LG expire : il faut le renouveler (option automatique dans l'installateur).

## Mettre ses propres photos

```sh
webos/build-wallpaper.sh photo1.jpg photo2.jpg photo3.jpg photo4.jpg photo5.jpg
```

Il faut `ffmpeg`. Si toutes les photos font au moins 3840x2160, une version 4K est aussi créée : ajouter alors
`{ "quality": "4k", "path": "assets/wallpaper-4k.mp4" }` dans `wallpaperVideo.variants` de `theme.json`.
Mettre aussi `CREDITS.txt` à jour. `distributions/` contient le paquet que la TV télécharge : après un changement, augmenter
`themeVersion` et le reconstruire avec le kit de thèmes (commandes `build` puis `collection`).
