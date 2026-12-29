# Dither Lab 2.2.3

**Application macOS de traitement graphique : tramage, risographie, sérigraphie et photocopie.**  
**macOS graphics processing application: halftones, risograph, screen printing and photocopying.**

[Français](#français) · [English](#english) · [Historique / Changelog](CHANGELOG.md)

## Français

Dither Lab est une application graphique bilingue conçue pour explorer les trames, les textures et les techniques d’impression. Le traitement s’effectue localement et l’aperçu permet de comparer l’image source au résultat.

### Traitements
- Seuil et postérisation.
- Trames AM de points, de lignes (droites, croisées, ondulées) et à motif personnalisé.
- Trame FM stochastique circulaire et pointillisme organique.
- Diffusion d’erreur (Floyd–Steinberg, Atkinson, Jarvis–Judice–Ninke, Stucki, Burkes, Sierra), bruit binaire, Bayer 8 × 8.
- Simulations d’impression : risographie, sérigraphie et photocopie/Xerox.

### Installation sur macOS
1. Télécharger le code source (bouton **Code → Download ZIP**), puis décompresser l’archive.
2. Quitter une éventuelle ancienne instance de Dither Lab.
3. Dans Terminal, ouvrir le dossier décompressé et exécuter :

   ```bash
   bash install.command
   ```

Le script requiert les outils de ligne de commande Xcode, compile l’application native en Swift et l’ouvre depuis `Build/Dither Lab.app`. La signature est locale ; l’application n’est pas notarisée par Apple. Aucune compilation sur macOS n’a été effectuée pendant la préparation de la 2.2.3 ; les versions précédentes ont été testées sur Mac Apple Silicon.

### Fonctionnement
Importer une image ou ouvrir un projet `.dlab`, choisir un traitement, régler les niveaux et les paramètres, puis exporter en PNG ou SVG. Les réglages peuvent être sauvegardés dans des projets ou dans la bibliothèque de préréglages. Selon le traitement, on peut conserver les couleurs source ou choisir les couleurs d’encre et de papier.

La version 2.2.3 limite l’épaisseur des lignes à 25–250 % et conserve le pas de pixel de 1–128 px. Les projets 2.2.2 contenant des épaisseurs de 251–400 % sont ramenés à 250 % à l’ouverture.

### Limites connues
Les SVG complexes peuvent être volumineux et ralentir les logiciels de dessin vectoriel. Les masques de couleur et les effets de mélange peuvent être interprétés différemment selon le logiciel. Pour une restitution bitmap, privilégier le PNG. Les simulations d’impression ne sont pas des épreuves colorimétriques certifiées.

## English

Dither Lab is a bilingual graphics application for exploring halftones, textures and print techniques. Processing takes place locally; the preview allows comparison with the source image.

### Features
- Threshold and posterization.
- AM dot, line (straight, crossed and wavy) and custom-pattern screens.
- Stochastic circular FM screening and organic stippling.
- Error diffusion (Floyd–Steinberg, Atkinson, Jarvis–Judice–Ninke, Stucki, Burkes, Sierra), binary noise and Bayer 8 × 8.
- Risograph, screen-printing and photocopier simulations.

### Installation on macOS
1. Download the source code (**Code → Download ZIP**) and extract the archive.
2. Quit any running instance of Dither Lab.
3. Open Terminal in the extracted folder and run:

   ```bash
   bash install.command
   ```

The script requires Xcode Command Line Tools, builds the native Swift application, signs it locally, and opens `Build/Dither Lab.app`. The app is not Apple-notarized. This 2.2.3 build has not been compiled on macOS during preparation; previous versions were tested on Apple Silicon.

### Workflow
Import an image or open a `.dlab` project, select a process, adjust tonal levels and settings, then export to PNG or SVG. Save projects and reusable presets. Depending on the process, use the source colours or choose ink and paper colours.

Line thickness is limited to 25–250%; pixel step remains 1–128 px. Older 2.2.2 projects with line thickness between 251 and 400% are clamped to 250% on opening.

### Known limitations
Complex SVGs may be large and slow to edit. Mask and blending behaviour can vary between vector applications. Use PNG for bitmap fidelity. Print simulations are not certified colour proofs.

---

Technical details: [changelog](CHANGELOG.md) · [2.2.3 checks](VERIFICATIONS-2.2.3.txt).

## Licence / License

**© 2026 FredRId** — Conception graphique / Graphic design: FredRId. Développement assisté par ChatGPT / Development assisted by ChatGPT.

Dither Lab est gratuit pour les usages personnels, artistiques amateurs et pédagogiques autorisés. Tout usage commercial ou professionnel hors enseignement est interdit sans autorisation écrite préalable. Le logiciel est à code source consultable, mais n'est pas open source.

Dither Lab is free for permitted personal, amateur artistic and educational use. Commercial or professional use outside teaching is prohibited without prior written permission. The software is source-available, not open source.

[Licence du logiciel / Software licence](LICENSE.md) · [Licence de la documentation / Documentation licence](DOCUMENTATION-LICENSE.md).
