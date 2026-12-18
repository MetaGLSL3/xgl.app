# xgl.app

Éditeur de fragment shader GLSL en direct, inspiré de [twigl.app](https://twigl.app), avec un code beaucoup plus court.
Un seul fichier `index.html`, sans dépendance ni build.

**Site :** https://metaglsl3.github.io/xgl.app/

## Variables disponibles

| Nom  | Type    | Description                  |
|------|---------|------------------------------|
| `r`  | `vec2`  | résolution du canvas         |
| `t`  | `float` | temps en secondes            |
| `m`  | `vec2`  | souris (de 0 à 1)            |
| `FC` | `vec4`  | `gl_FragCoord`               |
| `o`  | `vec4`  | couleur de sortie            |

## Exemple

```glsl
void main(){o=vec4(FC.xy/r,sin(t),1);}
```

## Raccourcis

- `Ctrl+Entrée` : cacher ou montrer l'éditeur
- Le code est stocké dans l'URL (`#...`, compressé si c'est plus court) : copiez le lien pour le partager.

## Boutons

| Bouton | Action |
|--------|--------|
| `\|\|` / `>` | pause / reprise du temps `t` |
| `\|<` | remet `t` à 0 |
| `rec` / `stop` | enregistre la sortie en `xgl.webm` (démarre à `t=0`) |
| `lien` | copie un lien en lecture seule (`?v` : éditeur caché, `Ctrl+Entrée` pour l'afficher) |
| `[ ]` | plein écran |

## Développement local

```sh
python -m http.server
```

Puis ouvrir http://localhost:8000.

## Feuille de route

Voir [ROADMAP.md](ROADMAP.md).

## Auteur

Patrick JAILLET — patrick1971jaillet@gmail.com
Dépôt : https://github.com/MetaGLSL3/xgl.app

## Licence

[MIT](LICENSE) © 2026 Patrick JAILLET
