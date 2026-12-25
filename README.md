# Dither Lab 2.1

Application macOS de traitement graphique : tramage, risographie, sérigraphie et photocopie. Version de clôture basée sur 1.9.23.

## Installation
Décompresser l’archive, quitter toute ancienne instance, puis ouvrir Terminal dans le dossier décompressé et lancer `bash install.command`. Les outils de ligne de commande Xcode sont nécessaires. Le script compile et signe localement l’application dans `Build/Dither Lab.app`, puis l’ouvre. Conserver le dossier ou déplacer l’application dans Applications après avoir quitté celle-ci. La signature est locale, sans notarisation Apple. Le même identifiant d’application est conservé pour préserver les préférences.

## Utilisation
1. Importer une image ou ouvrir un projet `.dlab`.
2. Choisir un traitement dans le panneau gauche. Ajuster les niveaux d’entrée et de sortie dans le panneau droit.
3. Régler la trame, le pas de pixel, la densité ou les paramètres propres au traitement. Les boutons de réinitialisation permettent de revenir aux valeurs initiales.
4. En risographie ou sérigraphie, régler chaque encre indépendamment : couleur, séparation, fusion, opacité, densité, grain et défauts d’impression. Utiliser Solo ou Voir séparation pour contrôler une encre. Copier/coller les réglages entre encres sans modifier leur couleur.
5. Enregistrer le projet pour conserver l’image et les réglages. Utiliser la bibliothèque de préréglages pour réutiliser les réglages sur d’autres images.
6. Exporter en PNG ou SVG. Choisir les dimensions et la résolution ; pour le PNG multicouche, choisir le composite, les encres séparées ou les séparations monochromes. Le SVG multicouche conserve les groupes d’encres. Le menu ne propose plus de réduction de qualité vectorielle.

## Traitements
- Diffusion d’erreur : Floyd–Steinberg, Atkinson, Jarvis–Judice–Ninke, Stucki, Burkes, Sierra.
- Trames et valeurs : Bayer, seuil, aléatoire, points, lignes, postérisation, stochastique, stippling, moirage, ondulée et personnalisée.
- Impression : risographie, sérigraphie et photocopie/Xerox.

## Raccourcis
| Raccourci | Action |
|---|---|
| Cmd N / Cmd W | Nouveau projet / fermer le projet |
| Cmd O | Ouvrir un projet |
| Cmd I | Importer une image |
| Cmd S | Enregistrer |
| Cmd Maj S | Enregistrer sous |
| Cmd E | Exporter |
| Cmd Z / Cmd Maj Z | Annuler / rétablir |
| Cmd 1 / Cmd 0 | Taille réelle / adapter |
| Cmd Q | Quitter |

## Limites connues
Le SVG peut être plus sombre dans Illustrator que dans Dither Lab. Cette différence est acceptée pour cette version. Les trames fines peuvent générer de nombreux tracés et ralentir Illustrator. Pour un rendu bitmap, privilégier le PNG. Aucun changement du moteur de rendu ou du mode SVG maximal n’a été effectué depuis 1.9.23. Les vérifications de syntaxe JavaScript et shell ont été réalisées ; la compilation et les tests macOS de cette version restent à effectuer sur le Mac.

## Sources et archivage
`Sources/main.swift` : interface native et gestion des fichiers. `Sources/index.html` : interface et moteur graphique. `Sources/AppIcon.icns` : icône. `install.command` : compilation locale. Ne pas publier les projets personnels ni le dossier Build. Aucune licence de redistribution n’est imposée par cette archive ; choisir une licence avant publication publique si souhaité.

### 2.0.1
Suppression de la confirmation intermédiaire des statistiques SVG. Le choix du dossier et le moteur vectoriel restent inchangés.

### 2.1
- Entrée valide les dialogues HTML, Échap annule ; Tab conserve la navigation dans les dialogues. Entrée dans un champ numérique valide uniquement la saisie.

### Affichage 2.1
Premier lancement en plein écran natif macOS. Ctrl + Cmd + F bascule le mode ; le dernier état est mémorisé. Les réglages des panneaux restent inchangés.

Export 2.1 : fichier unique enregistré directement avec un nom lié au traitement ; dossier uniquement pour plusieurs fichiers.

2.1 : correction de la transmission du nom source lors du chargement. Les anciens projets portant un nom erroné ne peuvent pas retrouver automatiquement le nom original. Moteur graphique inchangé.
