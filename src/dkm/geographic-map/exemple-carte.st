"@title: Carte de France
@description: Carte geographique de la France avec les grandes villes, couche topographique. A l'ouverture, la carte s'ajuste automatiquement pour couvrir tous les lieux
@category: Geographie
@tags: carte ; geographie ; OpenStreetMap
@author: <author>
@class: GeoMap"

GeoMap title: 'Carte de France' ::
	layer: #topographic;
	addPlace: 'Paris';
	addPlace: 'Lyon';
	addPlace: 'Marseille';
	addPlace: 'Bordeaux' at: 44.84 @ -0.58;
	addPlace: 'Nantes' at: 47.22 @ -1.55;
	addPlace: 'Lille';
	view
