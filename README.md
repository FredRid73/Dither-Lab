# Dither Lab 2.2.3

**Application macOS de traitement graphique : tramage, risographie, sérigraphie et photocopie.**  
**macOS graphics processing application: halftones, risograph, screen printing and photocopying.**

[Français](#français) · [English](#english) · [Historique / Changelog](CHANGELOG.md)

## Téléchargement / Download — Dither Lab 2.2.3

**Application macOS prête à l'emploi / Ready-to-use macOS application**

| Mac | Téléchargement / Download |
| --- | --- |
| Apple Silicon (M1, M2, M3, M4 et suivants) | **[⬇ Télécharger / Download Apple Silicon (.zip)](https://github.com/FredRid73/Dither-Lab/releases/download/v2.2.3/Dither-Lab-2.2.3-macOS-Apple-Silicon.zip)** |
| Intel | **[⬇ Télécharger / Download Intel (.zip)](https://github.com/FredRid73/Dither-Lab/releases/download/v2.2.3/Dither-Lab-2.2.3-macOS-Intel.zip)** |

**macOS 13 ou supérieur / macOS 13 or later.** Décompresser le ZIP, déplacer Dither Lab.app dans Applications et ouvrir. / Extract the ZIP, move Dither Lab.app to Applications and open it.

[Mode d'emploi français (PDF)](https://github.com/FredRid73/Dither-Lab/releases/download/v2.2.3/Dither-Lab-2.2.3-Mode-emploi-FR.pdf) · [English user guide (PDF)](https://github.com/FredRid73/Dither-Lab/releases/download/v2.2.3/Dither-Lab-2.2.3-User-guide-EN.pdf) · [Toutes les versions / All releases](https://github.com/FredRid73/Dither-Lab/releases)

## Français

Dither Lab est une application graphique bilingue conçue pour explorer les trames, les textures et les techniques d’impression. Le traitement s’effectue localement et l’aperçu permet de comparer l’image source au résultat.

### Traitements
- Seuil et postérisation.
- Trames AM de points, de lignes (droites, croisées, ondulées) et à motif personnalisé.
- Trame FM stochastique circulaire et pointillisme organique.
- Diffusion d’erreur (Floyd–Steinberg, Atkinson, Jarvis–Judice–Ninke, Stucki, Burkes, Sierra), bruit binaire, Bayer 8 × 8.
- Simulations d’impression : risographie, sérigraphie et photocopie/Xerox.

### Installation sur macOS
**Aucune compilation, aucun Terminal et aucun Xcode nécessaires.**

1. Téléchargez l'archive précompilée correspondant à votre Mac dans le tableau ci-dessus.
2. Quittez toute ancienne instance de Dither Lab, puis décompressez l'archive ZIP.
3. Déplacez **Dither Lab.app** dans le dossier **Applications**, puis ouvrez-la.

Configuration minimale : macOS 13 (Ventura). Les applications sont compilées séparément pour Apple Silicon et Intel et ne sont pas notarisées par Apple. Si macOS bloque le premier lancement, vérifiez l'origine du téléchargement et utilisez, si nécessaire, l'autorisation proposée dans **Réglages Système → Confidentialité et sécurité**.

Le bouton vert **Code → Download ZIP** télécharge uniquement les sources, destinées aux personnes souhaitant compiler elles-mêmes le logiciel. Il ne faut pas utiliser cette archive pour l'installation normale. Le script `install.command` est réservé à la compilation depuis les sources.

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
**No compilation, Terminal or Xcode required.**

1. Download the prebuilt archive for your Mac from the table above.
2. Quit any running instance of Dither Lab, then extract the ZIP archive.
3. Move **Dither Lab.app** to the **Applications** folder and open it.

Minimum requirement: macOS 13 (Ventura). Separate Apple Silicon and Intel builds are provided; they are not notarized by Apple. If macOS blocks the first launch, verify the download source and, if necessary, use the approval offered in **System Settings → Privacy & Security**.

The green **Code → Download ZIP** button downloads source files only, for users who wish to compile the application themselves. Do not use that archive for a normal installation. The `install.command` script is reserved for source builds.

### Workflow
Import an image or open a `.dlab` project, select a process, adjust tonal levels and settings, then export to PNG or SVG. Save projects and reusable presets. Depending on the process, use the source colours or choose ink and paper colours.

Line thickness is limited to 25–250%; pixel step remains 1–128 px. Older 2.2.2 projects with line thickness between 251 and 400% are clamped to 250% on opening.

### Known limitations
Complex SVGs may be large and slow to edit. Mask and blending behaviour can vary between vector applications. Use PNG for bitmap fidelity. Print simulations are not certified colour proofs.

---

Technical details: [changelog](CHANGELOG.md) · [2.2.3 checks](VERIFICATIONS-2.2.3.txt).

## Licence / License

**© 2026 FredRid** — Conception graphique / Graphic design: FredRid. Développement assisté par ChatGPT / Development assisted by ChatGPT.

Dither Lab est gratuit pour les usages personnels, artistiques amateurs et pédagogiques autorisés. Tout usage commercial ou professionnel hors enseignement est interdit sans autorisation écrite préalable. Le logiciel est à code source consultable, mais n'est pas open source.

Dither Lab is free for permitted personal, amateur artistic and educational use. Commercial or professional use outside teaching is prohibited without prior written permission. The software is source-available, not open source.

[Licence du logiciel / Software licence](LICENSE.md) · [Licence de la documentation / Documentation licence](DOCUMENTATION-LICENSE.md).
