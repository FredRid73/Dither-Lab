# DITHER LAB 2.2.3 — FINALISATION

- Épaisseur des lignes : de 25 à 250 % (valeur par défaut : 100 %), pour les trames droites, croisées et ondulées.
- Le pas de pixel reste réglable de 1 à 128 px. Aucun autre changement dans les traitements ou les exports.
- Les projets 2.2.2 avec une épaisseur supérieure à 250 % sont ramenés à 250 % à l’ouverture.

--- HISTORIQUE 2.2.2 ---

# DITHER LAB 2.2.2 — DERNIERS AJUSTEMENTS

- Pas de pixel : maximum 128 px au lieu de 16 px ; paramètre commun aux traitements qui l’affichent, dont Bayer 8 × 8. Valeur usine inchangée. À 128 px, une matrice complète couvre environ 1 024 × 1 024 pixels source, à pleine résolution.
- Épaisseur des lignes : maximum 400 % au lieu de 175 %, pour les lignes droites, croisées et ondulées. Valeur usine inchangée (100 %). Les traits peuvent se rejoindre dans les ombres.
- Aucun changement des algorithmes de rendu, de l’export SVG, de l’interface ou des palettes.
- Installation : quitter Dither Lab, décompresser dans un nouveau dossier, puis exécuter bash install.command.

--- HISTORIQUE 2.2.1 ---

# DITHER LAB 2.2.1 — FINITIONS
- Icônes de réinitialisation : niveaux indépendants et traitement complet, couleurs comprises. Infobulles FR/EN.
- Trame de points : pas de pixel masqué, échantillonnage tonal interne de 2 px ; espacement en pixels source, indépendant du zoom.
- Espacement principal et secondaire : maximum 800 px (ancien 60). Ondulations : amplitude jusqu'à 800 px (ancien 60), période jusqu'à 2400 px (ancien 200). Les curseurs réservent leur première moitié aux anciennes plages, la saisie numérique reste précise.
- Diffusion d'erreur : contraste et focus du champ de perturbation revus.
- Motif personnalisé : le losange par défaut est exporté en tracés géométriques groupés ; les SVG compatibles gardent leur motif natif réutilisé ; pour PNG ou SVG non natif le contour du motif est vectorisé une seule fois à partir du masque. Les contours géométriques sont une approximation du contour raster et de son anticrénelage ; PNG inchangé.
- Tramage numérique dense : traits vectoriels horizontaux de largeur un pixel de la grille, regroupés en tracés ; aucun pixel perdu. Illustrator peut vectoriser les contours de ces traits si nécessaire. Pour les autres traitements raster, export à partir de la grille de calcul plutôt que de l'image déjà agrandie.
- SVG couleur : champ de chrominance quantifié à 16 valeurs par canal, écart d'au plus 8/255 par canal dans le champ chromatique, rectangles consécutifs fusionnés. Le PNG et la couleur de l'aperçu restent inchangés. Le masque demeure présent pour les effets couleur ; les fichiers très denses peuvent toujours être lourds. Les encres indépendantes des simulations d'impression restent inchangées.
- Tests Linux : 21 modes monochromes comparés à la 2.2 sur mire synthétique, identiques aux valeurs par défaut ; plages étendues testées ; sept SVG ouverts/rastérisés dans Inkscape. Test du nouveau tramage dense exactement identique pixel par pixel sur une mire binaire. Sur PNG Floyd–Steinberg fourni (7 728 × 5 152 px), nouveau SVG de 55 Mo environ contre 121 Mo dans l'archive (revectorisation du PNG à pleine taille, mêmes pixels, pas de test d'ouverture du fichier de 55 Mo dans Illustrator).
- À vérifier sur macOS : installation, déplacement des curseurs, réinitialisations et focus natif WebKit, ouverture des SVG couleur et lourds dans Illustrator. Aucun test de compilation native sur ce système Linux.
INSTALLATION : décompresser, puis bash install.command dans le dossier DitherLab-2.2.1.

--- HISTORIQUE 2.2 ---

# DITHER LAB 2.2 — HARMONISATION DES TRAITEMENTS ET COULEURS SOURCE

- Chaque traitement possède un bouton « Tout réinitialiser (traitement et couleurs) ». Il rétablit les niveaux, le pas de pixel, les paramètres spécifiques, la palette et l’inversion ; il conserve l’image et le motif importés. Les paramètres communs (niveaux, palette, pas de pixel) sont partagés entre les traitements.
- « Réinitialiser les niveaux » reste indépendant et remet les cinq valeurs tonales à 0 / 1 / 255 / 0 / 255.
- « Conserver les couleurs d’origine » : option désactivée initialement, mémorisée dans le projet et les préréglages. Seuil reste un traitement binaire à deux couleurs. Les variantes des lignes et de la diffusion d’erreur partagent leur option de couleur.
- Postérisation : quantification des canaux RVB. Trames, pointillisme et photocopie : dépôt d’encre local dérivé des couleurs source et couverture issue du traitement. Le champ chromatique est échantillonné à 768 px maximum sur le grand côté, sans réduire la définition du masque/traitement ; les teintes sont donc une approximation locale. La palette d’encre fixe est inactive en mode source, et le papier est conservé (sauf postérisation).
- Risographie et sérigraphie : séparation cyan-magenta-jaune et superposition des encres, avec réglages indépendants. Les anciens calques manuels sont retrouvés à la désactivation de l’option. Simulation graphique, pas épreuve colorimétrique certifiée.
- SVG couleur : tracés vectoriels + champ de couleurs vectoriel sous masque de luminance ; aucune image incorporée. L’ouverture et l’édition dans Illustrator doivent être confirmées sur Mac. L’option SVG léger de la photocopie n’est pas proposée en mode couleur.
- Stochastique circulaire : diamètre minimal 1 px (ancien minimum 2 px ; valeur usine 16 px inchangée). Sur des trames très denses, aperçu tonal allégé possible ; export exact à diamètre demandé, dans les limites de poids existantes.
- Pointillisme organique : diamètre usine 10 px au lieu de 36 px ; variation usine 40 % au lieu de 65 % ; densité 100 %. Compensation du recouvrement et de la variation de taille. Le diamètre reste réglable jusqu’à 120 px pour les effets abstraits. Les anciennes valeurs restent importables, mais le rendu organique est recalibré.
- Vérification du moteur en environnement Linux (Canvas natif Node), mais pas de test du binaire Swift/WebKit sur macOS. Voir PROTOCOLE-TESTS-2.2.txt et VERIFICATIONS-2.2.txt.

INSTALLATION : depuis le dossier décompressé, exécuter bash install.command. Les sources et le script de compilation sont inclus.

--- HISTORIQUE 2.1.33 ---

# DITHER LAB 2.1.33 — POUSSIÈRES ET CALCUL PHOTOCOPIE

- Poussières progressives : densité normalisée, formes irrégulières et tailles variées.
- Même logique de texture pour le pas de pixel 1 et 2, et pour l'aperçu.
- L'accumulation des poussières avec les passages est modérée.
- Calcul optimisé, notamment quand les effets sont désactivés.
- Conservation du rendu sans poussières (vérification pixel par pixel).
- Interface, autres traitements, formats de projets et méthodes d'export inchangés.
- Attention : les anciens projets contenant des poussières donnent un rendu différent.
- Vérification sur Mac nécessaire ; voir PROTOCOLE-TESTS-2.1.33.txt.

Installation : quitter Dither Lab, décompresser dans un nouveau dossier,
puis exécuter bash install.command. Conserver la version précédente.

--- HISTORIQUE 2.1.32 ---

# DITHER LAB 2.1.32 — APERÇU PHOTOCOPIE RÉACTIF

- Deux voies de calcul indépendantes : aperçu rapide et résultat définitif.
- Aperçu de travail actualisé pendant les réglages (480 px maximum).
- Annulation des calculs définitifs obsolètes.
- Affinage après relâchement et une courte temporisation.
- La couverture des poussières est approximée dans le seul aperçu réduit.
- Rendu définitif, courbe des réglages, projets, exports et autres
  traitements inchangés. Le SVG Photocopie reste à améliorer séparément.
- Vérification sur Mac nécessaire ; voir PROTOCOLE-TESTS-2.1.32.txt.

Installation : quitter Dither Lab, décompresser dans un nouveau dossier,
puis exécuter bash install.command. Conserver la version précédente.

--- HISTORIQUE 2.1.31 ---

# DITHER LAB 2.1.31 — FLUIDITÉ PHOTOCOPIE / XEROX

- Calcul Photocopie déporté dans un worker en arrière-plan.
- Réutilisation de la source, du calcul tonal et des buffers de passes.
- Pas de recalcul pour les paramètres d'un effet désactivé.
- Dernier réglage prioritaire ; calcul complet au relâchement.
- Rendu et exports conservés, sans changement des autres traitements.
- Interface de la 2.1.30 conservée.
- Tests moteur : identité pixel par pixel avec 2.1.30.
  Voir VERIFICATIONS-2.1.31.txt et PROTOCOLE-TESTS-2.1.31.txt.
- Performances natives macOS à confirmer.
Installation : quitter Dither Lab, décompresser dans un nouveau dossier,
puis exécuter bash install.command. Conserver la version précédente.

--- HISTORIQUE 2.1.30 ---

# Dither Lab 2.1.30 — Retouches ergonomiques

Version 2.1.29 conservée à l’identique, en dehors de deux retouches visuelles :
- suppression des petites flèches d’incrémentation des champs numériques ;
  conservation de la saisie directe, des réglettes et des flèches clavier ;
- espacement de 12 px entre les boutons des dialogues de préréglages.
Aucun changement des traitements, de la résolution, des encres, des préréglages,
du PNG ou du SVG. Les contrôles natifs +/− du zoom sont conservés.

--- HISTORIQUE 2.1.29 ---

# Dither Lab 2.1.29 — SVG risographie compact

Version dérivée de la 2.1.28. L’aperçu, le PNG et les séparations PNG
demeurent inchangés. Un seul export SVG vectoriel, avec groupes d’encres.

Pour une risographie exclusivement stochastique (FM), si les masques sont
très complexes, l’export choisit automatiquement une grille vectorielle
plus espacée (facteur 2 à 4). Un même échantillon par cellule est utilisé
pour toutes les encres, afin de respecter statistiquement leurs surfaces,
leurs recouvrements et le papier apparent. La géométrie est ensuite
vectorisée en contours et regroupée sans bandes horizontales continues.
Le format physique, les couleurs des encres, leurs opacités et fusions
restent inchangés. Aucun bitmap dans le SVG.

Le grain vectoriel est nécessairement un peu plus gros : ce n’est plus
une reproduction pixel pour pixel du PNG. Les petites images et les
trames simples, AM, continues ou mixtes gardent leur export historique.
Aucun nouveau choix de format ni de qualité n’est ajouté.

Essai plein format : 26,64 → 6,63 Mo, 7,70 → 1,80 million de segments H/V.
Les performances réelles et la colorimétrie d’Illustrator sur Mac
restent à vérifier. Voir VERIFICATIONS-2.1.29.txt.

## Historique 2.1.28
Cette version repart directement de la 2.1.27.
- Export SVG Riso unique : encres indépendantes, groupes nommés,
  fusions et opacités conservées, aucune réduction de résolution.
- Regroupement adaptatif des contours binaires ; grain inchangé.
- PNG et autres traitements préservés.
- Ancien mode SVG précomposé retiré (diagnostic terminé).
- Tests : voir LISEZ-MOI.txt et VERIFICATIONS-2.1.28.txt.

## Documentation historique 2.1.26

# Dither Lab 2.1.26 — retour ciblé à la version 2.1.23

Cette version repart directement des sources de la 2.1.23. Le moteur de tramage, les masques et la géométrie risographique sont ceux
de la version de référence. Un nouveau réglage global d'éclaircissement
des encres (0–35 %, 0 par défaut) multiplie leur opacité par un facteur
commun, sans changer la trame, les couleurs des encres ou les séparations.
À 0, le rendu et les groupes SVG historiques sont conservés. Le réglage
s'applique à l'aperçu, au SVG et aux PNG couleur, mais pas aux séparations
monochromes. Commencer à 5 ou 10 % si nécessaire.
Les expérimentations 2.1.24/25 ne sont pas intégrées.

L'export SVG Photocopie bénéficie d'une option facultative, activée
par défaut dans ce traitement : aplats simplifiés, grains d'encre et grains
papier en groupes séparés. Le résultat reste intégralement vectoriel, mais
n'est pas pixel-identique au PNG et le papier est opaque. Le mode historique
est disponible en décochant cette option. Le PNG et tous les autres
traitements ne sont pas modifiés. Le poids SVG de la risographie dense
n'est pas corrigé par ce retour : la priorité est sa fidélité graphique.

Voir VERIFICATIONS-2.1.26.txt pour les résultats des tests.
Les notes ci-dessous décrivent la version de référence et son historique ;
les deux exceptions sont l'option Photocopie et l'éclaircissement Riso.

---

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


### 2.1.17 — Validation de l’export SVG de la trame personnalisée

La structure de la 2.1.16 est conservée à l’identique, conformément au test d’ouverture dans Illustrator : une définition native du motif, des instances vectorielles avec leurs matrices originales, un unique masque d’écrêtage global rectangulaire à la taille du document et un rectangle de fond indépendant. Aucun découpage destructif, aucune simplification des tracés ni réduction de résolution. Les autres traitements, l’aperçu et les réglages restent inchangés.

Le message d’Illustrator sur une éventuelle perte du masque lors d’une **réexportation SVG Tiny** ne signifie pas que le masque a été perdu à l’ouverture. Pour conserver le masque, enregistrer en AI ou utiliser un format SVG complet. Le temps d’ouverture dépend notamment du nombre d’instances et de la complexité du motif. Cette version ne promet pas d’amélioration de ce temps.


### 2.1.18 — Trame de lignes SVG et réimportation
- Le mode Trame de lignes exporte des rubans vectoriels à largeur variable, calculés directement à partir de la grille tonale interpolée. L’angle, le pas et les niveaux sont conservés ; l’écrêtage aux dimensions du document s’effectue par un seul masque. Les rubans ne sont plus découpés en composants de pixels. Les détails ponctuels détachés de l’axe ne sont pas reproduits ; le rendu SVG peut donc légèrement différer de l’aperçu bitmap.
- Les SVG issus directement de Dither Lab, à proportions inchangées, sont réimportés à la résolution de leur viewBox, et non à la résolution CSS implicite de 96 ppp. Les autres SVG sont traités comme auparavant.
- La trame personnalisée, le stippling et les autres traitements conservent leurs moteurs et leurs exports.


### 2.1.19 — Bibliothèque de préréglages
- Boutons regroupés : Réappliquer / Actualiser, Nouveau préréglage, Renommer / Dupliquer, Importer / Exporter, Supprimer.
- Réappliquer rétablit les valeurs enregistrées, même si le préréglage est déjà sélectionné. Actualiser enregistre les réglages actifs après confirmation. L’état modifié est explicite.
- Les nouveaux préréglages sauvegardent également le motif (masque PNG ou source SVG native), son nom et ses décalages. La source photographique n’est pas incluse. Les anciens préréglages restent disponibles sans modification automatique ; actualiser un ancien préréglage après import du motif souhaité pour le rendre complet.
- Fermer les anciennes versions avant de modifier la bibliothèque partagée ; éviter les écritures concurrentes. Aucun changement de moteur graphique ni d’export SVG.

### 2.1.20 — Nomenclature et menus de traitements (essai)

Réorganisation du panneau gauche en cinq familles : Valeurs tonales, Trames AM,
Trames FM, Trames expérimentales et Simulations d’impression. Les 20 traitements
sont disponibles dans 12 entrées principales. Les trois familles avec variantes
(Trame de lignes, Trame stochastique, Diffusion d’erreur) affichent un menu
déroulant textuel, sans vignette, lorsqu’elles sont sélectionnées. Un clic sur
une famille inactive retrouve sa dernière variante utilisée dans la session.
Les menus se synchronisent avec l’annulation/rétablissement et le chargement de
projets ou de préréglages : les identifiants historiques sont conservés.

Le pas de pixel est placé sous Réglages avancés pour les points, les lignes
droites et les lignes ondulées : il reste disponible avec les mêmes valeurs
et le même effet. Le moirage conserve son fonctionnement et ses paramètres.
Les modes d’impression conservent leurs calques d’encre.

Les six algorithmes de diffusion d’erreur sont maintenus pour l’évaluation
comparative. Le test numérique sur une mire commune montre des distributions
distinctes, ce qui ne suffit pas pour garantir un aspect visuel distinct.
Pour comparer sur le Mac : ouvrir une même image, fixer le pas de pixel,
les niveaux, le seuil, l’intensité, la perturbation et le zoom, puis changer
uniquement l’algorithme via le menu. Examiner les gris moyens et les détails
en pleine résolution. Aucun algorithme n'a été supprimé ou recalibré.

Moteurs de rendu et d’export, format des projets, stockage des préréglages
et nommage des fichiers exportés de la version 2.1.19 inchangés. Les noms
techniques historiques peuvent encore apparaître dans la barre d’état et
les fichiers exportés.

Vérifications avant livraison : syntaxe JavaScript, correspondance des 20
identifiants, logique de navigation/restauration dans un banc de test DOM
simulé, comparaison du code de rendu et d’export avec la 2.1.19, essais
numériques des six noyaux de diffusion. La compilation Swift et le test
visuel natif sur macOS/Illustrator restent à effectuer sur le Mac.


### 2.1.21 — Ergonomie, comparaison et réactivité des trames

- Ouverture en plein écran par défaut, avec préférence explicite dans Dither Lab > Réglages. Quitter le plein écran pendant une session ne modifie plus cette préférence.
- Trois qualités d’aperçu : Standard (1024 px), Haute (2048 px, valeur par défaut pour une ancienne préférence Automatique), Pleine résolution.
- Comparaison : une seule image, original à gauche et résultat à droite. Glisser le séparateur vertical, double-cliquer pour le centrer. Au clavier : flèches, Début et Fin lorsque le séparateur a le focus.
- Pas de pixel directement accessible dans les modes concernés ; le menu Réglages avancés a été retiré.
- Annuler et Rétablir utilisent des flèches circulaires symétriques dans des boutons carrés.
- Diffusion d’erreur : intensité de 0 à 100 %. Les valeurs supérieures issues des anciens projets ou préréglages sont ramenées à 100 % à l’application. Trois méthodes visibles : Floyd–Steinberg, Atkinson et Jarvis–Judice–Ninke. Les méthodes Stucki, Burkes et Sierra sont encore prises en charge pour les anciens projets et préréglages : elles apparaissent si un état qui les utilise est chargé.
- Aperçu allégé pendant les gestes, puis retour à la qualité sélectionnée. Les trames de points et de lignes sont calculées par courtes tranches annulables ; le cache tonal est réutilisé lorsque les niveaux restent identiques. Les grilles très denses de points utilisent un aperçu analytique optimisé (anticrénelage approché ; les points sous-pixel peuvent temporairement être rendus sous forme de valeurs tonales pendant le geste).
- Export : le moteur pleine résolution et les géométries natives SVG existantes restent inchangés. La qualité choisie dans l’aperçu n’abaisse pas la résolution d’export.
- Essais automatisés : syntaxe JavaScript, 20 identifiants de modes, trois méthodes visibles, restitution des anciens modes, égalité pixel à pixel des trames régulières sur une image de contrôle, annulation des aperçus obsolètes, et test synthétique de trame dense 3584 × 5376 px. Compilation macOS et temps de calcul sur Mac à vérifier sur la machine utilisateur.

### 2.1.22 — Tramage FM et traitements différenciés

Nouveau moteur de points en coordonnées continues. Un ensemble stochastique de centres séparés est généré par graine ; des points supplémentaires recouvrent progressivement la surface dans les ombres. La densité est calibrée par mesure de la couverture sur le motif stochastique périodique support. Le diamètre est constant (pixel source), indépendamment du zoom et de la qualité d’aperçu. Le motif spatial est réutilisé avec des activations indépendantes ; ce n’est pas un RIP industriel.

Le pointillisme organique utilise un autre processus : positions aléatoires libres, taille et fréquence variables suivant le ton, densité artistique réglable. Le bruit binaire conserve ses pixels carrés volontaires et la diffusion conserve ses noyaux historiques. Les anciens identifiants sont maintenus pour charger les projets et préréglages sans conversion destructive.

Les nouveaux SVG contiennent des contours circulaires vectoriels groupés, avec découpe géométrique des points de bord. Aucun masque ni bitmap incorporé. Les autres traitements AM et les simulations d’impression gardent leurs moteurs. Un plafond de centres candidats limite les diamètres excessivement petits ; le diamètre effectif est signalé à l’utilisateur.

Voir `VERIFICATIONS-2.1.22.txt` pour la procédure de validation rapide. La mention de tests macOS et Illustrator non réalisés reste valable.

### 2.1.23 — Géométrie des trames et précision des réglages

- Trame de lignes : Épaisseur de 25 à 175 %, neutre à 100 %, indépendante
  de l'espacement. Lignes droites, ondulées et croisées/moirage. Pour les
  lignes droites, le paramètre est également appliqué aux rubans du SVG.
  L'épaisseur maximale d'un ruban est le pas de trame (fusion visuelle
  possible dans les ombres). Les ondulées et le moirage conservent leur
  export antérieur.
- FM circulaire : suppression du changement automatique du diamètre,
  minimum de 2 px. Calcul par tranches, annulable à l'export. Quand le
  diamètre est très petit, les aperçus réduits signalent une approximation
  tonale ; pleine résolution et export calculent le diamètre demandé. Le
  SVG très dense déclenche une confirmation ; limite explicite d'environ
  250 Mo de commandes de tracés circulaires, sans modifier les points.
- Pointillisme organique : minimum de référence 2 px, variation du
  diamètre indépendante du choix des centres. La densité et les tons
  déterminent toujours le nombre de points. Les tailles individuelles
  peuvent être inférieures au diamètre de référence.
- Trame de points AM : export direct des contours circulaires générés
  par le moteur, y compris les bords découpés. Les arcs sont assemblés
  en tracés composés ; plus de vectorisation de l'anticrénelage bitmap.
- Champs numériques : transmission des valeurs valides dès la saisie
  ou l'action des flèches ; normalisation à la validation, synchronisation
  avec les curseurs. Meilleure lisibilité du focus.
- Anciens projets et préréglages : épaisseur 100 % si le paramètre est
  absent. Le moteur FM et le pointillisme corrigés peuvent donner un rendu
  différent avec d'anciens préréglages (le diamètre demandé est enfin
  respecté, la variation ne modifie plus les centres). Aucun ancien
  fichier n'est réécrit par l'installation.
- Photocopie, autres moteurs et organisation générale inchangés.
  Voir VERIFICATIONS-2.1.23.txt pour le protocole et les tests réalisés.
