# DKM Geo Map

Carte geographique dynamique : une zone rendue avec des tuiles
OpenStreetMap, des lieux nommes marques par un point, une barre
d'echelle et une couche de tuiles seleccionnable (urbain, topographique,
satellite, humanitaire, historique, ou personnalisée).

## Installation

Dans Cuis-Smalltalk :

```smalltalk
Feature require: '/chemin/vers/DKM-Geo-Map.pck.st'.
```

## DSL

```smalltalk
GeoMap title: 'Carte de France' ::
	layer: #topographic;          " #urban #topographic #satellite #humanitarian #historical, ou custom """
	addPlace: 'Paris';            " geocode via Nominatim (OpenStreetMap) """
	addPlace: 'Bordeaux' at: 44.84 @ -0.58;  " ou coordonnees explicites latitude@longitude """
	centerOn: 'France';           " centre la carte sur un lieu """
	view
```

A l'ouverture, la carte s'ajuste automatiquement aux lieux designes :
le plus grand niveau de zoom OSM tel que tous les lieux tiennent dans la
vue (avec une marge de 30 px, zoom plafonne a 16) est choisi, et la carte
est centree sur le centre de leur boite englobante. `zoom:` n'est donc
utile que sans lieux.

Couche personnalisée :

```smalltalk
GeoMap title: '...' ::
	layer: #maCouche url: 'https://tiles.example.org/{z}/{x}/{y}.png' attribution: '© ...';
	...
	view
```

## Interaction

- Glisser (bouton gauche) : deplacer la carte
- Molette souris ou roue de zoom (bord droit) : zoomer. Le zoom est fluide
  (scale continu) et, quand il franchit un seuil de x2, le niveau de tuiles
  OSM change : de nouvelles tuiles sont alors telechargees au niveau
  superieur/inferieur, le point sous le curseur reste fixe, et la barre
  d'echelle est recalculee.
- Menu halo (bouton droit sur la vue) : changer de couche
- Barre d'echelle (coin bas gauche) : la longueur est calculee avec la resolution
  au sol **au centre de la vue** (latitude du centre). En deplacant la carte le
  long d'un meridien, la barre varie : c'est la distorsion de la projection Web
  Mercator (facteur sec(latitude)), conformement voulue — un point pedagogique
  sur les projections.

## Classes

- `GeoMap` : Presenter, DSL
- `GeoMapModel` : modele (lieux, couche, zoom, centre, projection Web Mercator)
- `GeoMapPlace` : un lieu (nom, latitude, longitude)
- `GeoMapLayer` : registre des couches de tuiles
- `GeoMapService` : geocodage Nominatim + cache des tuiles
- `GeoMapCanvas` : canvas **viewport de taille fixe** (taille du container, position 0@0) :
  le pan/zoom modifient le centre-monde dans le modèle, jamais la taille du canvas
  (evite les ralentissements de Cuis avec un morph de plusieurs dizaines de milliers de px)
- `GeoMapView` : vue (canvas pan/zoom + widgets)
- `GeoMapScaleBar` : barre d'echelle avec attribution
