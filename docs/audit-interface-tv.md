# Audit : ce qui fait une excellente interface de téléviseur

Rédigé le 27 décembre 2026, avant toute modification d'un téléviseur. Il sert à décider quoi
construire, et quoi corriger dans ce dépôt avant de s'en servir.

## En bref

1. **Les gens veulent moins, pas plus** : pas de publicité, quelques applications, une réponse immédiate.
2. **Leur plus gros reproche aux launchers alternatifs est la fiabilité** : le bouton Home revient à
   l'écran d'usine, une mise à jour casse tout, la TNT ou le HDMI ne marche plus.
3. **Le launcher de ce dépôt est un bon point de départ, mais ses scripts ne sont pas encore sûrs.**
   Si l'installation échoue, ils désactivent quand même l'écran d'accueil d'origine.
4. **Il n'est pas personnalisable depuis le canapé** : changer le dock demande de recompiler.

## Méthode et limites

- **Lu à la source** : guides TV d'Android, règles tvOS d'Apple, Nielsen Norman Group, aide Google TV,
  presse spécialisée, projets communautaires.
- **Avis d'utilisateurs** : 120 avis Google Play (80 pour Projectivy, dont 40 français, et 40 pour AT4K),
  triés par pertinence.
- **Biais** : ces avis viennent de gens qui cherchaient déjà à remplacer leur écran d'accueil. Ils disent
  ce qu'attend ce public, pas l'ensemble des téléspectateurs.
- **Reddit** : seulement des titres et extraits, pas les fils complets.
- **Non testé** : aucune mesure sur un vrai téléviseur. La colonne « État » vient de la lecture du code et
  de deux simulations de scripts sans téléviseur.

## Ce que disent les utilisateurs

| Thème | Exemples (Google Play) |
|---|---|
| Fin des publicités | « évite les pubs omniprésentes et intrusives de Google » (5★, oct. 2026) |
| Réactivité | Shield 2017, launcher d'origine désactivé par ADB : « le gain de fluidité et de réactivité est immédiat » (5★, mars 2026) |
| Simplicité | « Ma télé a enfin une interface simple » (5★, juin 2024) |
| Home qui ne tient pas | « on se retrouve toujours avec l'accueil de son propre téléviseur » (1★, nov. 2026) |
| TNT perdue | Après une mise à jour Sony : « TV bloquée plus de TNT » (1★, fév. 2026) |
| HDMI perdu | « my HDMI signal isn't working after updating the launcher » (TCL, 3★, oct. 2026) |
| Touches de télécommande | « YouTube button and Netflix button on my remote no longer work » (4★, nov. 2026) |
| Lenteur au réveil | Commandes prises en compte « every 20-30 seconds » (1★, août 2026) |
| État réseau faux | Indique « no connection even though I'm connected » (AT4K, 4★, août 2026) |
| Demandes | Centre de contrôle à la tvOS, météo, contrôle de la musique en cours |

Ces avis ne prouvent pas la cause des pannes. Ils indiquent quoi tester en priorité.

**Contrepoint.** Tout le monde ne déteste pas ces publicités. Un rapport Parks Associates de 2026
annoncerait 65 % de satisfaits de leur quantité et de leur emplacement, alors que TiVo relève plus d'un
tiers de plaintes. Je n'ai vu ces chiffres que dans des résumés de recherche : à ne pas citer comme acquis.

## Ce que disent les professionnels

- **Android** : retour « instantané et distinct » à chaque touche, texte lisible à 3 mètres, écran non
  surchargé, un rôle clair par direction, éléments importants à 48 dp des côtés et 27 dp du haut et du bas.
- **Apple** : le focus dit à tout moment où l'on est ; ne jamais le déplacer sans action de l'utilisateur ;
  images bord à bord, animations subtiles.
- **Nielsen Norman Group** : réduire le nombre d'appuis, rendre la recherche visible, afficher le nom des
  éléments. L'article date de 2015, mais la télécommande à flèches n'a pas changé.
- **Android, mémoire** : sur un téléviseur de 1 Go, viser moins de 160 Mo de mémoire anonyme et 30 à 40 Mo
  de graphismes. Trop de mémoire utilisée retarde le retour à l'accueil.

## Innovations : à prendre ou à laisser

| Idée | Origine | Avis |
|---|---|---|
| Fonds animés, choix des thèmes affichés | tvOS 26 | **Prendre l'esprit** : photos en fondu, choix des photos. Pas de vidéo, trop lourde |
| Effet verre en temps réel | tvOS 26 | **Laisser** : réservé aux boîtiers récents, saccades signalées par un utilisateur. Une simple transparence suffit |
| Centre de contrôle | tvOS | **Prendre, en petit** : entrées, réseau, réglages |
| Gemini, images générées | Google TV | **Laisser** : exige Android TV 14 et Internet. Engadget juge l'ensemble « d'utile à superflu » |
| Changement de dock sans recompiler | cleanyourtv | **Prendre** : c'est la vraie personnalisation |

## Grille d'évaluation du launcher actuel

| Critère | État | Constat |
|---|---|---|
| Aucune publicité | ✅ | Pas d'accès Internet, aucune recommandation |
| Focus prévisible | ✅ | Voisins fixés pour chaque direction, bords sans retour à la ligne |
| Focus mémorisé | ⚠️ | Perdu quand la liste des applications est reconstruite |
| Marges de sécurité | ✅ | 48 dp sur les côtés, 30 dp en bas |
| Lisibilité à 3 m | ⚠️ | Date et salutation à 10 sp, à juger sur l'écran réel |
| Fluidité | ⚠️ à mesurer | Jusqu'à six couches plein écran ; le halo est recréé à chaque image de l'animation |
| Mémoire | ✅ probable | Environ 4 Mo par photo, 8 Mo pendant le fondu |
| Fonds automatiques | ✅ | 12 paysages, fondu toutes les 10 minutes |
| Personnalisation | ❌ | Dock, photos et rythme fixés à la compilation |
| Langue | ❌ | Textes en anglais (« GOOD MORNING », « ALL APPS ») |
| Réseau | ❌ | Affiche « Offline » sur un téléviseur relié par câble |
| Accessibilité | ❌ | Tuiles sans description pour un lecteur d'écran |
| Compatibilité | ❌ | Exige Android 11 ; un téléviseur sous Android 9 ou 10 refusera l'application |
| Touches YouTube/Netflix | ❓ | À tester sur le téléviseur |

## Sécurité des scripts : à corriger avant tout usage

| Gravité | Problème | Vérification |
|---|---|---|
| **Critique** | `build-and-install.sh` désactive l'accueil d'origine même si l'installation échoue, puis affiche « Installed » | Reproduit en simulation |
| **Élevée** | Aucune sauvegarde de l'état initial | Aucune trace dans les scripts |
| **Élevée** | `restore.sh` réactive toute la liste, y compris ce qui était déjà désactivé avant : ce n'est pas l'état initial | Reproduit en simulation |
| Moyenne | `tv.py --batch` ne signale jamais un échec | Lecture du code |
| Moyenne | `find-tv.sh` ne trouve rien sous Linux : option `-G` refusée par `nc` | Reproduit |
| Moyenne | Pas de prise en charge du débogage sans fil avec code d'appairage | Lecture du code |

## Désactivation d'applications : les règles

**Toujours conserver** : services Google Play, réglages, interface système, clavier, tuner et entrées HDMI,
service de télécommande `com.google.android.tv.remote.service`.

**Toujours demander avant** : Chromecast intégré, recherche vocale, lecteur USB, TV en direct, recopie
d'écran, économiseur d'écran, jeux, applications de streaming.

**Procédure** : une application à la fois, contrôle du résultat, puis test de Home, du HDMI, de la TNT, du
son et de la veille.

**À savoir** : l'installation par ADB n'est pas soumise à la vérification des développeurs imposée par
Google depuis 2026. En revanche, une mise à jour du téléviseur peut rétablir l'accueil d'origine. Il faut
aussi couper le débogage à la fin, car il laisse un accès ouvert sur le réseau.

## Trois façons d'y arriver

| Option | Pour | Contre |
|---|---|---|
| **A. Améliorer ce dépôt** (recommandé) | Style Apple TV et fondu déjà là, code court et vérifiable | Corrections à faire avant usage |
| **B. Adopter [cleanyourtv](https://github.com/Gathin23/cleanyourtv)** | Sauvegarde, garde-fous et listes par modèle déjà faits | Pas de fondu entre photos, projet plus vaste |
| **C. AT4K ou Projectivy (Play Store)** | Cinq minutes, aucun code | Contournement de Home fragile, options payantes |

Le mode « Applications uniquement » de Google TV ne suffit pas : selon l'aide de Google, il affiche encore
du contenu sponsorisé et coupe la recherche et l'Assistant.

## Critères de réussite, à mesurer sur le téléviseur

1. Home ramène à l'accueil depuis une application, après une veille et après un redémarrage.
2. HDMI, TNT, son, télécommande et veille fonctionnent comme avant.
3. Aucune publicité sur l'écran d'accueil.
4. Mémoire et fluidité mesurées avant et après, avec les mêmes commandes.
5. Le dock se modifie avec la télécommande.
6. La restauration rend un état identique à la sauvegarde, vérifié par comparaison.

## Sources

- Android : [conception TV](https://developer.android.com/design/ui/tv/guides/foundations/design-for-tv),
  [focus](https://developer.android.com/design/ui/tv/guides/styles/focus-system),
  [mise en page](https://developer.android.com/design/ui/tv/guides/styles/layouts),
  [mémoire](https://developer.android.com/training/tv/playback/memory),
  [vérification des développeurs](https://developer.android.com/developer-verification/guides/faq)
- Apple : [tvOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-tvos),
  [focus](https://developer.apple.com/design/human-interface-guidelines/focus-and-selection)
- [Nielsen Norman Group](https://www.nngroup.com/articles/smart-tv-usability/)
- Google TV : [mode Applications uniquement](https://support.google.com/googletv/answer/10070784)
- Mise à jour et launchers : [Android Authority](https://www.androidauthority.com/google-tv-update-blocks-projectivy-override-3649445/),
  [Phonandroid](https://www.phonandroid.com/google-tv-une-mise-a-jour-empeche-ce-launcher-anti-pub-de-se-lancer-voici-comment-regler-le-probleme.html)
  (qui l'attribue plutôt aux TCL),
  [comparatif AndroidTVNews](https://androidtvnews.com/android-tv-launchers/)
- Avis : [Projectivy](https://play.google.com/store/apps/details?id=com.spocky.projengmenu),
  [AT4K](https://play.google.com/store/apps/details?id=com.overdevs.at4k)
- Retours de terrain : [XDA](https://xdaforums.com/t/debloating-your-android-tv-over-adb-the-options-claude-code-codex-scripts-and-a-phone-only-app-tidytv.4805743/),
  [Mi TV sous Android 9](https://not-afraid.medium.com/debloating-my-mi-tv-and-replacing-home-with-a-minimal-home-screen-using-codex-ef4489abd91e)
- Vus seulement en résumé de recherche : [Engadget sur Gemini](https://www.engadget.com/home/home-theatre/google-tvs-new-gemini-features-range-from-useful-to-unnecessary-222900001.html),
  [MacRumors sur tvOS 26](https://www.macrumors.com/2025/06/09/tvos-26-liquid-glass-redesign-older-models/),
  [TiVo](https://ppc.land/tivo-home-screen-ads-beat-an-awareness-benchmark-4x-wunderkind-says/)
