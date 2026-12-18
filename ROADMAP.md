# ROADMAP — Xgl.app

Un éditeur de fragment shader en direct, façon [twigl.app](https://twigl.app), avec un code beaucoup plus court.
Hébergé sur GitHub Pages, un seul fichier `index.html`, sans dépendance ni build.

**Budget de code : 60 à 120 lignes.**

Dépôt : https://github.com/MetaGLSL3/xgl.app — Site : https://metaglsl3.github.io/xgl.app/
Licence MIT — © 2026 Patrick JAILLET

---

## Phase 0 — Mise en place
- [x] Créer le dépôt GitHub `MetaGLSL3/xgl.app` (https://github.com/MetaGLSL3/xgl.app)
- [x] Ajouter `index.html` vide à la racine
- [x] Ajouter un `README.md` (1 phrase + lien du site)
- [x] Ajouter `LICENSE` (MIT, © 2026 Patrick JAILLET)
- [x] Lancer un serveur local pour tester (`python -m http.server`)

## Phase 1 — Noyau (~40 lignes)
- [x] Canvas WebGL2 plein écran
- [x] Triangle plein écran via `gl_VertexID` (sans buffer)
- [x] Préambule GLSL injecté (`r`, `t`, `m`, `o`, `FC`)
- [x] `<textarea>` en superposition semi-transparente
- [x] Recompilation en direct à chaque saisie
- [x] Affichage des erreurs de compilation dans un `<pre>`
- [x] Conserver l'ancien programme actif si la compilation échoue
- [x] Boucle `requestAnimationFrame` (uniforms `r`, `t`, `m`)
- [x] Suivi de la souris (`m` entre 0 et 1)
- [x] Redimensionnement automatique du canvas

## Phase 2 — Fonctions twigl essentielles (~30 lignes)
- [x] Partage par URL (`location.hash`)
- [x] Chargement du code depuis le hash au démarrage
- [x] Gestion correcte de l'Unicode (`encodeURIComponent` au lieu de `btoa` brut)
- [x] Compteur de caractères
- [x] `Ctrl+Entrée` : cacher / montrer l'éditeur
- [x] Bouton plein écran (`requestFullscreen`)
- [x] Shader par défaut au premier chargement

## Phase 3 — Déploiement
- [ ] Pousser sur la branche `main`
- [x] Activer Pages : *Settings → Pages → Deploy from a branch → main / root*
- [x] Vérifier l'URL https://metaglsl3.github.io/xgl.app/
- [ ] Tester un lien partagé (hash) sur un autre appareil
- [ ] Vérifier le rendu sur mobile

## Phase 4 — Options (si l'envie vient)
- [x] Enregistrement WebM image par image avec `MediaRecorder` (~8 lignes)
- [x] Compression du hash avec `CompressionStream` (liens plus courts)
- [x] Uniform `t` contrôlable (pause / reprise / retour à 0)
- [x] Mode lecture seule (éditeur caché par défaut dans un lien partagé)

## Phase 5 — Compatibilité twigl geekest 300 es
- [x] Prélude `#version 300 es` (`r`, `t`, `m`, `f`, `b`, `s`, `o`, `FC`)
- [x] `void main` facultatif
- [x] Backbuffer `b` (image précédente)
- [x] Compteur d'images `f`
- [x] Fonctions `snoise2D`, `snoise3D`, `snoise4D`, `fsnoise`, `fsnoiseDigits`, `hsv`, `rotate2D`, `rotate3D`
- [x] Constantes `PI`, `PI2`
- [x] Aide intégrée (bouton `?`) et documentation dans le README
- [ ] Comparer le rendu de 5 shaders connus entre twigl.app et xgl.app
- [ ] Vérifier `fsnoise`, `fsnoiseDigits`, la plage de `m` et le type de `f` sur twigl.app

## Hors périmètre (volontairement coupé)
- [ ] ~~Coloration syntaxique (CodeMirror / Monaco)~~
- [ ] ~~Sound shader (Web Audio)~~
- [ ] ~~Export GIF~~
- [ ] ~~MRT (`o0`, `o1`, `b0`, `b1`)~~
- [ ] ~~Comptes, galerie, sauvegarde serveur~~

---

## Règles pour garder le code court
- [ ] Variables globales d'une lettre
- [ ] `id` HTML utilisés directement comme variables JS
- [ ] Constantes WebGL numériques (`35633`, `35632`, `35713`)
- [ ] Gestionnaires `oninput=` / `onpointermove=` plutôt que `addEventListener`
- [ ] CSS en 3 ou 4 lignes (`position:fixed` partout)
- [ ] Aucune bibliothèque externe, jamais
- [ ] Vérifier le nombre de lignes à chaque phase (`wc -l index.html`)

## Règles du dépôt
- [ ] Auteur unique : Patrick JAILLET (fichiers, commits, descriptions, issues, pull requests)
- [ ] Aucun co-auteur : pas de ligne `Co-Authored-By` dans les commits
- [ ] Aucune mention d'outil tiers de génération dans le code, les commentaires, le README, la LICENSE ni le ROADMAP
- [ ] Relire `git log` et `git diff --staged` avant chaque push
