# xgl.app

Éditeur de fragment shader GLSL en direct, inspiré de [twigl.app](https://twigl.app), avec un code beaucoup plus court.
Une page `index.html` (60 lignes) et une bibliothèque de fonctions `snippets.glsl`, sans dépendance ni build.

**Site :** https://metaglsl3.github.io/xgl.app/

## Variables

Compatible avec le mode **geekest 300 es** de twigl.app.

| Nom  | Type        | Description                                   |
|------|-------------|-----------------------------------------------|
| `r`  | `vec2`      | résolution du canvas                          |
| `t`  | `float`     | temps en secondes                             |
| `m`  | `vec2`      | souris (de 0 à 1, `y` vers le haut)           |
| `f`  | `float`     | numéro d'image                                |
| `b`  | `sampler2D` | image précédente : `texture(b,FC.xy/r)`       |
| `s`  | `float`     | son (non géré, vaut toujours 0)               |
| `o`  | `vec4`      | couleur de sortie                             |
| `FC` | `vec4`      | `gl_FragCoord`                                |

## Fonctions fournies

| Fonction | Rôle |
|----------|------|
| `snoise2D(vec2)`, `snoise3D(vec3)`, `snoise4D(vec4)` | bruit simplex |
| `fsnoise(vec2)`, `fsnoiseDigits(vec2)` | bruit rapide (`float`) |
| `hsv(h,s,v)` | couleur HSV vers RGB (`vec3`) |
| `rotate2D(a)` | matrice de rotation (`mat2`) |
| `rotate3D(a,axe)` | matrice de rotation (`mat3`) |
| `PI`, `PI2` | constantes (`PI2 = 2*PI`) |

`void main(){...}` est facultatif : si le code ne contient pas `void main`, il est enveloppé automatiquement.

```glsl
o=vec4(FC.xy/r,sin(t),1);
```

Exemple avec l'image précédente (traînées) :

```glsl
o=f<2.?vec4(1,0,0,1):texture(b,FC.xy/r)*.98+vec4(snoise2D(FC.xy/50.+t))*.02;
```

## Compatibilité avec twigl.app

- Gérés : `r`, `t`, `m`, `f`, `b`, `o`, `FC`, `void main` facultatif, `#version 300 es`, fonctions fournies, `PI`, `PI2`.
- Non gérés : sound shader (`s` vaut 0), MRT (`o0`, `o1`, `b0`, `b1`), les autres modes (classic, geek, geeker, versions sans 300 es), export GIF / PNG / JPEG.
- Le prélude exact de twigl n'est pas publié en détail : les valeurs de `fsnoise` / `fsnoiseDigits`, la plage de `m` et le type de `f` sont reconstruits d'après la documentation. Pour vérifier un shader précis, comparez son rendu sur twigl.app et sur xgl.app.

## Aide intégrée

Le bouton `?` de l'éditeur affiche la liste des variables et des fonctions.

## Boutons et raccourcis

| Bouton | Action |
|--------|--------|
| `\|\|` / `>` | pause / reprise du temps `t` |
| `\|<` | remet `t` et `f` à 0 |
| `rec` / `stop` | enregistre la sortie en `xgl.webm` (démarre à `t=0`) |
| `lien` | copie un lien en lecture seule (`?v` : éditeur caché) |
| `[ ]` | plein écran |
| `?` | aide |

- `Ctrl+Entrée` : cacher ou montrer l'éditeur.
- Le code est stocké dans l'URL (`#...`, compressé si c'est plus court) : copiez le lien pour le partager.

## Fichiers

| Fichier | Contenu |
|---------|---------|
| `index.html` | éditeur, rendu WebGL2, partage, enregistrement, aide |
| `snippets.glsl` | fonctions GLSL fournies (bruit, hsv, rotations) |

## Développement local

```sh
python -m http.server
```

Puis ouvrir http://localhost:8000. Un serveur est nécessaire : `snippets.glsl` est chargé avec `fetch`, ce qui ne marche pas en ouvrant le fichier directement.

## Feuille de route

Voir [ROADMAP.md](ROADMAP.md).

## Auteur

Patrick JAILLET — patrick1971jaillet@gmail.com
Dépôt : https://github.com/MetaGLSL3/xgl.app

## Licence

[MIT](LICENSE) © 2026 Patrick JAILLET

Le bruit simplex de `snippets.glsl` vient de [webgl-noise](https://github.com/ashima/webgl-noise) (© 2011 Ashima Arts, Ian McEwan et Stefan Gustavson, licence MIT).
