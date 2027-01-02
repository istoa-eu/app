'From Cuis7.11 [latest update: #8456] on 31 December 2026 at 6:58:10 pm'!
'Description '!
!provides: 'DKM-Geo-MapVector' '1.2.0'!
!requires: 'UI-Widgets' '1.75.0' '1.*.*'!
!requires: 'DKM-Core' '1.25.2' '1.*.*'!
!requires: 'WebClient' '1.40.0' '1.*.*'!
!requires: 'JSON' '1.31.0' '1.*.*'!
SystemOrganization addCategory: 'DKM-Geo-MapVector'!


!classDefinition: #GeoMap category: 'DKM-Geo-MapVector'!
DKMCanvasPresenter subclass: #GeoMap
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMap class' category: 'DKM-Geo-MapVector'!
GeoMap class
	instanceVariableNames: ''!

!classDefinition: #GeoMapLayer category: 'DKM-Geo-MapVector'!
Object subclass: #GeoMapLayer
	instanceVariableNames: ''
	classVariableNames: 'Layers'
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapLayer class' category: 'DKM-Geo-MapVector'!
GeoMapLayer class
	instanceVariableNames: ''!

!classDefinition: #GeoMapPlace category: 'DKM-Geo-MapVector'!
Object subclass: #GeoMapPlace
	instanceVariableNames: 'name latitude longitude color description'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapPlace class' category: 'DKM-Geo-MapVector'!
GeoMapPlace class
	instanceVariableNames: ''!

!classDefinition: #GeoMapService category: 'DKM-Geo-MapVector'!
Object subclass: #GeoMapService
	instanceVariableNames: ''
	classVariableNames: 'TileCache'
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapService class' category: 'DKM-Geo-MapVector'!
GeoMapService class
	instanceVariableNames: 'vectorTileCache'!

!classDefinition: #GeoMapVectorTile category: 'DKM-Geo-MapVector'!
Object subclass: #GeoMapVectorTile
	instanceVariableNames: 'layers'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapVectorTile class' category: 'DKM-Geo-MapVector'!
GeoMapVectorTile class
	instanceVariableNames: ''!

!classDefinition: #GeoMapModel category: 'DKM-Geo-MapVector'!
DKMCanvasModel subclass: #GeoMapModel
	instanceVariableNames: 'places layer zoom center markerColor'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapModel class' category: 'DKM-Geo-MapVector'!
GeoMapModel class
	instanceVariableNames: ''!

!classDefinition: #GeoMapCanvas category: 'DKM-Geo-MapVector'!
DKMCanvas subclass: #GeoMapCanvas
	instanceVariableNames: 'markerFont scaledTileCache cacheScale viewScale prefetching hoveredPlace vectorFormCache cacheTileSize'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapCanvas class' category: 'DKM-Geo-MapVector'!
GeoMapCanvas class
	instanceVariableNames: 'vectorFonts'!

!classDefinition: #GeoMapScaleBar category: 'DKM-Geo-MapVector'!
BoxMorph subclass: #GeoMapScaleBar
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapScaleBar class' category: 'DKM-Geo-MapVector'!
GeoMapScaleBar class
	instanceVariableNames: ''!

!classDefinition: #GeoMapView category: 'DKM-Geo-MapVector'!
DKMCanvasView subclass: #GeoMapView
	instanceVariableNames: 'scaleBar opened'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-MapVector'!
!classDefinition: 'GeoMapView class' category: 'DKM-Geo-MapVector'!
GeoMapView class
	instanceVariableNames: ''!


!GeoMap commentStamp: '<historical>'!
The presenter of a geographic map DKM.

Instance creation and DSL script:

	GeoMap title: 'Carte de France' ::
		layer: #vectorialTop;
		addPlace: 'Paris';
		addPlace: 'Lyon';
		addPlace: 'Marseille';
		addPlace: 'Bordeaux' at: 44.84 @ -0.58;
		view

Layers: #urban #topographic #satellite #humanitarian are bitmap tiles; #vectorialTop renders OpenFreeMap vector tiles (no API key) with a topographic paper style.

At opening, the map is automatically scaled and centered to cover all the designated places. Named places are geocoded with the Nominatim service, or can be given explicit coordinates with #addPlace:at: (latitude@longitude).!

!GeoMapLayer commentStamp: '<historical>'!
Registry of the tile layers. Class side holds a Dictionary mapping a layer Symbol to an Array (urlTemplate attribution). The urlTemplate contains the {z} {x} {y} placeholders of the slippy map tilenames convention. A .png template is a bitmap tile (fetched as a Form); a .pbf template is a vector tile (Mapbox Vector Tile, parsed by GeoMapVectorTile and drawn with the topographic vector style). #vectorialTop uses OpenFreeMap planet tiles, free and keyless (a User-Agent is required).!

!GeoMapPlace commentStamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
A named place on the map, with latitude and longitude in degrees (may be nil when not geocoded).!

!GeoMapService commentStamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
Class side services: geocoding place names with Nominatim (OpenStreetMap) and fetching/caching map tiles.!

!GeoMapModel commentStamp: 'hlsf 5/Dec/2026, 7:30 pm (UTC)'!
Model of a geographic map.
- places: a collection of GeoMapPlace
- layer: a Symbol designating the tile layer (#urban #topographic #satellite #humanitarian, or a custom registered one)
- zoom: the OSM zoom level (integer)
- center: latitude@longitude Point at the center of the map, or nil to compute it from the places
- markerColor: the default fill Color of the place marker disks (Color red when unset); each place may override it!

!GeoMapCanvas commentStamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
The canvas where the map is drawn: OSM tiles, place markers and the title. Its extent covers the whole world at the model zoom level (Web Mercator projection, 256 pixels tiles).!

!GeoMapScaleBar commentStamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
A widget drawn on top of the view, in its bottom left corner. It draws a scale bar with a round length (100 m, 1 km...) computed from the model zoom, the center latitude and the canvas scale, along with the tile layer attribution.!

!GeoMapView commentStamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
The view: a pannable/zoomable canvas plus a scale bar widget in the bottom left corner.!

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName
	"Geocode the place name with Nominatim, then add it with the default marker color"
	^ self addPlace: aName description: nil! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName at: aPoint
	"aPoint is latitude@longitude in degrees. Use nil when the place could not be geocoded"
	^ self addPlace: aName at: aPoint description: nil color: nil! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName at: aPoint color: aColor
	^ self addPlace: aName at: aPoint description: nil color: aColor! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName at: aPoint description: aDescription
	"aPoint is latitude@longitude in degrees. aDescription (String or Text) is shown as a balloon when hovering the place name"
	^ self addPlace: aName at: aPoint description: aDescription color: nil! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName at: aPoint description: aDescription color: aColor
	"aPoint is latitude@longitude in degrees. aDescription (String or Text) is shown as a balloon when hovering the place name. aColor is a Color for the marker disk, or nil to use the map default set with #markerColor:"
	| place |
	place := GeoMapPlace named: aName at: aPoint description: aDescription color: aColor.
	model addPlace: place.
	self refresh.
	^ place! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName color: aColor
	"Geocode the place name with Nominatim, then add it with marker disk color aColor"
	^ self addPlace: aName at: (GeoMapService geocode: aName) description: nil color: aColor! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName description: aDescription
	"Geocode the place name with Nominatim, then add it. aDescription (String or Text) is shown as a balloon when hovering the place name"
	^ self addPlace: aName at: (GeoMapService geocode: aName) description: aDescription color: nil! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:38 pm (UTC)'!
addPlace: aName description: aDescription color: aColor
	"Geocode the place name, then add it with description aDescription (String or Text, shown as balloon on hover) and marker disk color aColor"
	^ self addPlace: aName at: (GeoMapService geocode: aName) description: aDescription color: aColor! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
center: aPoint
	"Set the map center, aPoint is latitude@longitude in degrees"
	model center: aPoint.
	^ self! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
centerOn: aName
	"Geocode aName and center the map on it"
	| location |
	location := GeoMapService geocode: aName.
	location ifNotNil: [model center: location].
	^ self! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 31/Dec/2026, 4:07:38 pm (UTC)'!
effectiveMaxZoom
	"Zoom ceiling for this map: vector layers are served up to maxZoomFor: plus one
	over-zoom level, so that tiles never need to be magnified beyond a sane size."
	^ (GeoMapLayer isVectorial: model layer)
		ifTrue: [(GeoMapLayer maxZoomFor: model layer) + 1]
		ifFalse: [self maxZoom]
! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 31/Dec/2026, 5:24:18 pm (UTC)'!
layer: aSymbol
	"Set the tile layer, e.g. #urban #topographic #satellite #humanitarian, or a custom one registered with #layer:url:attribution:.
	The zoom is clamped to the new layer's effective maximum (vector layers serve fewer levels)."
	model layer: aSymbol.
	model zoom: ((model zoom max: 0) min: self effectiveMaxZoom).
	self refresh.
	^ self
! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
layer: aSymbol url: aTemplate attribution: anAttribution
	"Register a custom tile layer then use it. aTemplate contains {z} {x} {y} placeholders"
	GeoMapLayer register: aSymbol url: aTemplate attribution: anAttribution.
	^ self layer: aSymbol! !

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 11:17:46 am (UTC)'!
markerColor: aColor
	"Set the fill color of the place marker disks, e.g. Color blue. The outer ring of each marker stays black"
	model markerColor: aColor.
	self refresh.
	^ self! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 31/Dec/2026, 2:54:37 pm (UTC)'!
useVectorialTopLayer
	self layer: #vectorialTop
! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
view
	view canvas updateCanvas.
	^ super view! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 31/Dec/2026, 5:24:17 pm (UTC)'!
zoom: anInteger
	"Set the OSM zoom level, clamped to [0, effectiveMaxZoom] of the current layer"
	model zoom: ((anInteger max: 0) min: self effectiveMaxZoom).
	view canvas updateCanvas.
	^ self
! !

!GeoMap methodsFor: 'private' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
refresh
	view canvas redrawNeeded.
	view scaleBar ifNotNil: [:bar | bar redrawNeeded]! !

!GeoMap methodsFor: 'callback ui' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
maxZoom
	^ 19! !

!GeoMap methodsFor: 'callback ui' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
moveOXAction: increment
	"Horizontal wheel: pan the map left/right. increment is already a pixel delta
	(WheelMorph sends cursor delta * factor), so pan 1:1, the map follows the wheel."
	self panByLocalDelta: increment @ 0! !

!GeoMap methodsFor: 'callback ui' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
moveOYAction: increment
	"Vertical wheel: pan the map up/down. increment is already a pixel delta, pan 1:1."
	self panByLocalDelta: 0 @ increment! !

!GeoMap methodsFor: 'callback ui' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
panByLocalDelta: aPoint
	"Pan the map: aPoint is a drag delta in canvas local (screen) coordinates, the map content
	follows the mouse. In viewport drawing local = (world - centerWorld) * scale + extent/2,
	so a local delta corresponds to the world delta aPoint / scale."
	model panByWorldDelta: (aPoint / view canvas viewScale) negated.
	view canvas redrawNeeded! !

!GeoMap methodsFor: 'fitting' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
fitMaxZoom
	"Highest OSM zoom level used when auto-fitting the map to the places at opening"
	^ 16! !

!GeoMap methodsFor: 'fitting' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
fitToPlaces
	"Auto-fit at opening: choose the largest OSM zoom level at which the bounding box of all
	the located places fits in the canvas viewport (with a margin), then center the map on it."
	| located extent margin bestZoom bounds centerWorld worldSize half |
	located := model places select: [:each | each hasCoordinates].
	located isEmpty ifTrue: [^ self].
	extent := view canvas morphExtent.
	(extent x > 0 and: [extent y > 0]) ifFalse: [^ self].
	margin := 30.
	bestZoom := 0.
	0 to: self fitMaxZoom do: [:z |
		bounds := model worldBoundsOf: located atZoom: z.
		((bounds width <= (extent x - (2 * margin))) and: [bounds height <= (extent y - (2 * margin))])
			ifTrue: [bestZoom := z]].
	model zoom: bestZoom.
	view canvas viewScale: 1.
	bounds := model worldBoundsOf: located atZoom: bestZoom.
	centerWorld := bounds center.
	"clamp the center so the viewport stays inside the world (world is worldSize @ worldSize pixels)"
	worldSize := model worldSize.
	half := extent / 2.
	centerWorld := ((worldSize > extent x
		ifTrue: [(centerWorld x max: half x) min: (worldSize - half x)]
		ifFalse: [worldSize / 2])
		@ (worldSize > extent y
			ifTrue: [(centerWorld y max: half y) min: (worldSize - half y)]
			ifFalse: [worldSize / 2])).
	model panToWorldCenter: centerWorld.
	view canvas redrawNeeded.
	view scaleBar ifNotNil: [:bar | bar redrawNeeded].
	^ self! !

!GeoMap methodsFor: 'initialization' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
initialize
	super initialize.
	model := GeoMapModel new.
	view := GeoMapView presenter: self! !

!GeoMap methodsFor: 'menu actions' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
useSatelliteLayer
	self layer: #satellite! !

!GeoMap methodsFor: 'menu actions' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
useTopographicLayer
	self layer: #topographic! !

!GeoMap methodsFor: 'menu actions' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
useUrbanLayer
	self layer: #urban! !

!GeoMap methodsFor: 'zooming' stamp: 'hlsf 31/Dec/2026, 4:07:46 pm (UTC)'!
zoomAction: increment at: referencePoint
	"Zoom the map: scale smoothly in [1, 2), and when the scale crosses a power-of-two boundary,
	change the tile level (model zoom) so that fresh tiles are fetched at the new level.
	The scale never goes below 1 on the way out: tiles are therefore never shrunk for display
	(over-zoomed tiles look bad when de-zoomed), only magnified. The world point under
	referencePoint is kept fixed on screen by adjusting the model center (the canvas itself
	stays at 0@0 with a fixed extent: a viewport)."
	| canvas vpExtent oldScale oldZoom newScale newZoom worldPoint factor cwNew |
	canvas := view canvas.
	vpExtent := canvas morphExtent.
	oldScale := canvas viewScale.
	oldZoom := model zoom.
	newScale := (oldScale - increment) min: 4 max: 0.125.
	newZoom := oldZoom.
	[newScale >= 2 and: [newZoom < self effectiveMaxZoom]] whileTrue: [
		newZoom := newZoom + 1.
		newScale := newScale / 2].
	[newScale < 1 and: [newZoom > 0]] whileTrue: [
		newZoom := newZoom - 1.
		newScale := newScale * 2].
	"world point (old-zoom pixels) under referencePoint (container coords):
	local = (world - cw) * scale + extent/2, so world = cw + (referencePoint - extent/2) / scale"
	worldPoint := model projectCenter + ((referencePoint - (vpExtent / 2)) / oldScale).
	newZoom = oldZoom ifFalse: [
		factor := 2 raisedTo: (newZoom - oldZoom).
		worldPoint := worldPoint * factor.
		model zoom: newZoom].
	canvas viewScale: newScale.
	"new model center so that worldPoint (new zoom) stays under referencePoint: cw = w - (q - extent/2)/scale"
	cwNew := worldPoint - ((referencePoint - (vpExtent / 2)) / newScale).
	model panToWorldCenter: cwNew.
	canvas redrawNeeded.
! !

!GeoMap class methodsFor: 'DKM' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
codeSample
	^ 'GeoMap title: ''Carte de France'' ::
	layer: #topographic;
	addPlace: ''Paris'';
	addPlace: ''Lyon'';
	addPlace: ''Marseille'';
	addPlace: ''Bordeaux'' at: 44.84 @ -0.58;
	view
"At opening, the map automatically fits all the places in the view."'! !

!GeoMap class methodsFor: 'DKM' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
description
	^ 'Display a geographic map of a zone rendered with OpenStreetMap tiles, with named places marked on it, a selectable tile layer (urban, topographic, satellite...) and a scale bar.' translated! !

!GeoMap class methodsFor: 'DKM' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
menu: menuBuilder
	<geoMap>
	menuBuilder model: menuBuilder model presenter.
	menuBuilder newEntry: #urban ::
		label: 'Urban layer (OpenStreetMap)' translated;
		selector: #useUrbanLayer;
		order: 10.
	menuBuilder newEntry: #topographic ::
		label: 'Topographic layer' translated;
		selector: #useTopographicLayer;
		order: 20.
	menuBuilder newEntry: #satellite ::
		label: 'Satellite layer' translated;
		selector: #useSatelliteLayer;
		order: 30! !

!GeoMap class methodsFor: 'DKM' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
pragmaMenu
	^ #geoMap! !

!GeoMap class methodsFor: 'DKM' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
svgIcon
	^ '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 384 512"><path d="M192 0C86 0 0 86 0 192c0 77.4 27 99 172.3 309.7 9.5 13.8 29.9 13.8 39.4 0C357 291 384 269.4 384 192 384 86 298 0 192 0zm0 272c-44.2 0-80-35.8-80-80s35.8-80 80-80 80 35.8 80 80-35.8 80-80 80z"/></svg>'! !

!GeoMap class methodsFor: 'DKM' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
title
	^ 'Geo map' translated! !

!GeoMap class methodsFor: 'AI' stamp: 'Dr. Geo User 7/Dec/2026, 8:52:33 pm (UTC)'!
codeSampleForAI
	^ '| myMap |
myMap := GeoMap title: ''Carte de France''.
myMap
	layer: #urban;          " tile layer: #urban #topographic #satellite #humanitarian, or a custom one registered with layer:url:attribution: "
	zoom: 6;               " OSM zoom level, integer "
	markerColor: Color blue;  " default marker disk color, the outer ring stays black "
	addPlace: ''Paris'';   " geocoded with OpenStreetMap Nominatim "
	addPlace: ''Lyon'' at: 45.76 @ 4.83;  " or explicit latitude@longitude "
	addPlace: ''Marseille'' description: ''Port de la Méditerranée'';  " description shown as balloon on hover "
	addPlace: ''Bordeaux'' at: 44.84 @ -0.58 description: ''Port de la Lune'';  " explicit coordinates + description "
	addPlace: ''Nantes'' color: Color green;  " geocoded + disk color "
	addPlace: ''Lille'' description: ''Capitale des Flandres'' color: Color orange;  " geocoded + description + color "
	addPlace: ''Strasbourg'' at: 48.58 @ 7.75 description: ''Ville européenne'' color: Color purple;  " full form: coordinates + description + color "
	centerOn: ''France''.
myMap view'! !

!GeoMapLayer class methodsFor: 'initialization' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
initialize
	Layers := Dictionary new.
	self registerDefaults! !

!GeoMapLayer class methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
layers
	^ Layers ifNil: [
		Layers := Dictionary new.
		self registerDefaults.
		Layers]! !

!GeoMapLayer class methodsFor: 'registering' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
register: aSymbol url: aTemplate attribution: aString
	self layers at: aSymbol put: (Array with: aTemplate with: aString)! !

!GeoMapLayer class methodsFor: 'queries' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
attributionFor: aSymbol
	^ (self layers at: aSymbol ifAbsent: [^ nil]) second! !

!GeoMapLayer class methodsFor: 'queries' stamp: 'hlsf 31/Dec/2026, 2:54:22 pm (UTC)'!
isVectorial: aSymbol
	"Answer whether the layer renders vector (.pbf) tiles instead of bitmap tiles."
	| template |
	template := self urlTemplateFor: aSymbol.
	^ template notNil and: [(template findString: '.pbf') > 0]
! !

!GeoMapLayer class methodsFor: 'queries' stamp: 'hlsf 31/Dec/2026, 2:54:22 pm (UTC)'!
isVectorialUrl: aUrl
	^ aUrl notNil and: [(aUrl findString: '.pbf') > 0]
! !

!GeoMapLayer class methodsFor: 'queries' stamp: 'hlsf 31/Dec/2026, 3:59:46 pm (UTC)'!
maxZoomFor: aSymbol
	"Highest zoom level with actual tiles for this layer. Vector tiles from OpenFreeMap
	planet are only served up to z14; beyond, parent tiles are over-zoomed (magnified)."
	^ (self isVectorial: aSymbol) ifTrue: [14] ifFalse: [19]
! !

!GeoMapLayer class methodsFor: 'queries' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
tileUrlForLayer: aSymbol zoom: z x: x y: y
	| template |
	template := self urlTemplateFor: aSymbol.
	^ template ifNil: [nil] ifNotNil: [
		((template
			copyReplaceAll: '{z}' with: z printString)
				copyReplaceAll: '{x}' with: x printString)
				copyReplaceAll: '{y}' with: y printString]! !

!GeoMapLayer class methodsFor: 'queries' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
urlTemplateFor: aSymbol
	^ (self layers at: aSymbol ifAbsent: [^ nil]) first! !

!GeoMapLayer class methodsFor: 'class initialization' stamp: 'hlsf 31/Dec/2026, 2:54:30 pm (UTC)'!
registerDefaults
	Layers := Dictionary new.
	self
		register: #urban
			url: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png'
			attribution: '© OpenStreetMap contributors';
		register: #topographic
			url: 'https://tile.opentopomap.org/{z}/{x}/{y}.png'
			attribution: '© OpenTopoMap (CC-BY-SA)';
		register: #satellite
			url: 'https://server.arcgisonline.com/ArcGIS/rest/services/World_Imagery/MapServer/tile/{z}/{y}/{x}'
			attribution: '© Esri, Maxar, Earthstar Geographics';
		register: #humanitarian
			url: 'https://a.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png'
			attribution: '© Humanitarian OpenStreetMap Team';
		register: #vectorialTop
			url: 'https://tiles.openfreemap.org/planet/latest/{z}/{x}/{y}.pbf'
			attribution: '© OpenStreetMap contributors — OpenFreeMap vector tiles'
! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'Dr. Geo User 5/Dec/2026, 11:34:07 am (UTC)'!
color
	^ color! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'Dr. Geo User 5/Dec/2026, 11:34:07 am (UTC)'!
color: aColor
	color := aColor! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'Dr. Geo User 5/Dec/2026, 2:25:20 pm (UTC)'!
description
	^ description! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'Dr. Geo User 5/Dec/2026, 2:25:20 pm (UTC)'!
description: aStringOrText
	description := aStringOrText! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
latitude
	^ latitude! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
latitude: aNumber
	latitude := aNumber! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
longitude
	^ longitude! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
longitude: aNumber
	longitude := aNumber! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
name
	^ name! !

!GeoMapPlace methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
name: aString
	name := aString! !

!GeoMapPlace methodsFor: 'testing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
hasCoordinates
	^ latitude notNil and: [longitude notNil]! !

!GeoMapPlace methodsFor: 'printing' stamp: 'Dr. Geo User 5/Dec/2026, 2:25:20 pm (UTC)'!
balloonText
	description ifNotNil: [
		| text |
		text := (name, String lf, description) asText.
		text addAttribute: TextEmphasis bold from: 1 to: name size.
		^ text].
	self hasCoordinates
		ifTrue: [^ name, String lf, latitude printString, ' @ ', longitude printString]
		ifFalse: [^ name, String lf, 'not geocoded' translated]! !

!GeoMapPlace methodsFor: 'printing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
printOn: aStream
	aStream nextPutAll: name.
	self hasCoordinates
		ifTrue: [aStream nextPutAll: ' ('; print: latitude; nextPut: $@; print: longitude; nextPut: $)]! !

!GeoMapPlace class methodsFor: 'instance creation' stamp: 'Dr. Geo User 5/Dec/2026, 2:25:20 pm (UTC)'!
named: aName at: aPoint
	"aPoint is latitude@longitude in degrees, or nil"
	^ self named: aName at: aPoint description: nil color: nil! !

!GeoMapPlace class methodsFor: 'instance creation' stamp: 'Dr. Geo User 5/Dec/2026, 2:25:20 pm (UTC)'!
named: aName at: aPoint color: aColor
	^ self named: aName at: aPoint description: nil color: aColor! !

!GeoMapPlace class methodsFor: 'instance creation' stamp: 'Dr. Geo User 5/Dec/2026, 2:25:20 pm (UTC)'!
named: aName at: aPoint description: aDescription color: aColor
	"aPoint is latitude@longitude in degrees, or nil. aDescription is a String or Text shown as a balloon when hovering the place name, or nil. aColor is the marker disk fill color, or nil for the map default (#markerColor:)"
	^ self new
		name: aName;
		latitude: (aPoint ifNotNil: [aPoint x]);
		longitude: (aPoint ifNotNil: [aPoint y]);
		color: aColor;
		description: aDescription;
		yourself! !

!GeoMapPlace class methodsFor: 'instance creation' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
named: aName latitude: lat longitude: lon
	^ self new
		name: aName;
		latitude: lat;
		longitude: lon;
		yourself! !

!GeoMapService class methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
cachedTileAtUrl: aUrl
	"Answer the cached tile Form for aUrl, or nil if not fetched yet. No network access."
	^ self tileCache at: aUrl ifAbsent: [nil]! !

!GeoMapService class methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
tileCache
	^ TileCache ifNil: [TileCache := Dictionary new]! !

!GeoMapService class methodsFor: 'geocoding' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
geocode: aName
	"Answer latitude@longitude of aName using the OpenStreetMap Nominatim service, or nil on failure"
	| url json |
	url := 'https://nominatim.openstreetmap.org/search?format=json&limit=1&q=', aName percentEscapeUrl.
	json := [Json readFrom: (self httpGet: url) readStream] on: Error do: [^ nil].
	(json isEmptyOrNil or: [(json first isKindOf: Dictionary) not]) ifTrue: [^ nil].
	^ (json first at: 'lat') asNumber @ (json first at: 'lon') asNumber! !

!GeoMapService class methodsFor: 'tiles' stamp: 'Dr. Geo User 5/Dec/2026, 4:54:30 pm (UTC)'!
fetchTile: aUrl
	"Answer the tile Form in 32 bits per pixel (true color), so that later rescaling
	(magnify:to:smoothing:) interpolates real RGB values instead of colormap entries"
	| client resp stream form |
	form := [
		client := WebClient new.
		client timeout: 5.
		resp := client httpGet: aUrl.
		stream := (resp content asByteArray) readStream binary.
		ImageReadWriter formFromStream: stream] on: Error do: [nil].
	form ifNil: [^ nil].
	form depth = 32 ifTrue: [^ form].
	^ [form asFormOfDepth: 32] on: Error do: [form]! !

!GeoMapService class methodsFor: 'private' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
httpGet: aUrl
	| client content |
	client := WebClient new.
	client timeout: 5.
	content := (client httpGet: aUrl) content.
	^ content asString! !

!GeoMapService class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:53:37 pm (UTC)'!
userAgent
	^ 'iStoa-DKM/1.0 (Cuis-Smalltalk; https://istoa.local)'
! !

!GeoMapService class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:54:14 pm (UTC)'!
vectorTileCache
	^ VectorTileCache ifNil: [VectorTileCache := Dictionary new]
! !

!GeoMapService class methodsFor: 'cached forms' stamp: 'Dr. Geo User 5/Dec/2026, 5:41:28 pm (UTC)'!
tileAtUrl: aUrl
	"Answer a Form for the tile at aUrl, fetched once and cached. nil on failure (not cached,
	so a failed tile is retried on the next redraw). A nil cached value (legacy entry) is refetched."
	| form |
	form := self tileCache at: aUrl ifAbsent: [nil].
	form ifNil: [
		form := self fetchTile: aUrl.
		form ifNotNil: [self tileCache at: aUrl put: form]].
	^ form! !

!GeoMapService class methodsFor: 'vector tiles' stamp: 'hlsf 31/Dec/2026, 2:54:06 pm (UTC)'!
cachedVectorTileAtUrl: aUrl
	"Answer the cached parsed vector tile for aUrl, or nil if not fetched yet. No network access."
	^ self vectorTileCache at: aUrl ifAbsent: [nil]
! !

!GeoMapService class methodsFor: 'vector tiles' stamp: 'hlsf 31/Dec/2026, 5:23:53 pm (UTC)'!
fetchVectorTileAtUrl: aUrl
	"Download the .pbf at aUrl as raw bytes (gunzip when content-encoding is gzip), parse it.
	Answers nil on ANY failure: this runs in background prefetch processes where an
	unhandled error would open a modal Debugger and abort the headless VM."
	| client resp len raw |
	^ [ client := WebClient new.
		client timeout: 10.
		client userAgent: self userAgent.
		resp := client httpGet: aUrl.
		resp code = 200 ifFalse: [^ nil].
		len := resp contentLength.
		(len isNil or: [ len = 0 ]) ifTrue: [^ nil].
		raw := ByteArray new: len.
		resp contentStream next: len into: raw startingAt: 1.
		((resp headerAt: 'content-encoding') = 'gzip') ifTrue: [raw := raw unzipped].
		raw isEmpty ifTrue: [^ nil].
		GeoMapVectorTile parse: raw ] on: Error do: [nil]
! !

!GeoMapService class methodsFor: 'vector tiles' stamp: 'hlsf 31/Dec/2026, 2:54:06 pm (UTC)'!
vectorTileAtUrl: aUrl
	"Answer the parsed GeoMapVectorTile for aUrl, fetched once and cached. nil on failure (not cached, so a failed tile is retried on the next redraw)."
	| tile |
	tile := self vectorTileCache at: aUrl ifAbsent: [nil].
	tile ifNil: [
		tile := self fetchVectorTileAtUrl: aUrl.
		tile ifNotNil: [self vectorTileCache at: aUrl put: tile]].
	^ tile
! !

!GeoMapVectorTile methodsFor: 'initialization' stamp: 'hlsf 31/Dec/2026, 2:49:28 pm (UTC)'!
initialize
	layers := OrderedCollection new! !

!GeoMapVectorTile methodsFor: 'accessing' stamp: 'hlsf 31/Dec/2026, 2:49:28 pm (UTC)'!
addLayer: aLayer
	layers add: aLayer! !

!GeoMapVectorTile methodsFor: 'accessing' stamp: 'hlsf 31/Dec/2026, 2:49:28 pm (UTC)'!
layerNamed: aName ifAbsent: aBlock
	^ layers detect: [:l | (l at: #name) = aName] ifNone: aBlock! !

!GeoMapVectorTile methodsFor: 'accessing' stamp: 'hlsf 31/Dec/2026, 2:49:28 pm (UTC)'!
layerNames
	^ layers collect: [:l | l at: #name]! !

!GeoMapVectorTile methodsFor: 'accessing' stamp: 'hlsf 31/Dec/2026, 2:49:28 pm (UTC)'!
layers
	^ layers! !

!GeoMapVectorTile methodsFor: 'accessing' stamp: 'hlsf 31/Dec/2026, 5:44:07 pm (UTC)'!
stats
	"Answer Array(maxAbsCoord, maxRingSize, totalPoints) over all features of this tile."
	| maxAbs maxRing tot |
	maxAbs := 0. maxRing := 0. tot := 0.
	self layers do: [:layer |
		(layer at: #features) do: [:f |
			(f at: #parts) do: [:part |
				maxRing := maxRing max: part size.
				tot := tot + part size.
				part do: [:p |
					(p x isNumber and: [p y isNumber]) ifTrue: [
						maxAbs := maxAbs max: (p x abs max: p y abs)]]]]].
	^ Array with: maxAbs with: maxRing with: tot
! !

!GeoMapVectorTile class methodsFor: 'parsing' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
parse: aByteArray
	"Parse a Mapbox Vector Tile (protobuf wire format), answer the tile."
	| stream tile |
	stream := aByteArray readStream.
	tile := self new.
	[ stream atEnd ] whileFalse: [
		| tag field wire |
		tag := self readVarint: stream.
		field := tag >> 3.
		wire := tag bitAnd: 7.
		wire = 2 ifTrue: [
			| bytes |
			bytes := self readBytes: stream.
			field = 3 ifTrue: [ tile addLayer: (self parseLayer: bytes) ] ]
		ifFalse: [ self skipField: stream wire: wire ] ].
	^ tile! !

!GeoMapVectorTile class methodsFor: 'parsing' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
parseFeature: aByteArray keys: keys values: values
	| stream feature rawTags rawGeom type |
	stream := aByteArray readStream.
	rawTags := OrderedCollection new.
	rawGeom := OrderedCollection new.
	type := 0.
	[ stream atEnd ] whileFalse: [
		| tag field wire packed |
		tag := self readVarint: stream.
		field := tag >> 3.
		wire := tag bitAnd: 7.
		wire = 2 ifTrue: [
			packed := self readPackedVarints: (self readBytes: stream).
			field = 2 ifTrue: [ rawTags addAll: packed ].
			field = 4 ifTrue: [ rawGeom addAll: packed ] ]
		ifFalse: [
			field = 3 ifTrue: [ type := self readVarint: stream ]
				ifFalse: [ self skipField: stream wire: wire ] ] ].
	feature := Dictionary new.
	feature at: #type put: type.
	feature at: #tags put: (self tagsFrom: rawTags keys: keys values: values).
	feature at: #parts put: (self decodeGeometry: rawGeom type: type).
	^ feature! !

!GeoMapVectorTile class methodsFor: 'parsing' stamp: 'hlsf 31/Dec/2026, 2:50:32 pm (UTC)'!
parseLayer: aByteArray
	| stream layer keys values rawFeatures features layerName layerExtent |
	stream := aByteArray readStream.
	keys := OrderedCollection new.
	values := OrderedCollection new.
	rawFeatures := OrderedCollection new.
	layerName := ''. layerExtent := 4096.
	[ stream atEnd ] whileFalse: [
		| tag field wire |
		tag := self readVarint: stream.
		field := tag >> 3.
		wire := tag bitAnd: 7.
		wire = 2 ifTrue: [
			| bytes |
			bytes := self readBytes: stream.
			field = 1 ifTrue: [ layerName := self utf8String: bytes ].
			field = 2 ifTrue: [ rawFeatures add: bytes ].
			field = 3 ifTrue: [ keys add: (self utf8String: bytes) ].
			field = 4 ifTrue: [ values add: (self parseValue: bytes) ] ]
		ifFalse: [
			field = 5 ifTrue: [ layerExtent := self readVarint: stream ]
				ifFalse: [ self skipField: stream wire: wire ] ] ].
	features := rawFeatures collect: [:fb | self parseFeature: fb keys: keys values: values].
	layer := Dictionary new.
	layer at: #name put: layerName.
	layer at: #extent put: layerExtent.
	layer at: #features put: features.
	^ layer! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
decodeGeometry: anArray type: type
	"Decode MVT geometry commands into parts (OrderedCollections of Points in tile units)."
	| parts current x y pos cmdId count |
	parts := OrderedCollection new.
	current := nil.
	x := 0. y := 0. pos := 1.
	[ pos <= anArray size ] whileTrue: [
		| cmd |
		cmd := anArray at: pos.
		pos := pos + 1.
		cmdId := cmd bitAnd: 7.
		count := cmd >> 3.
		cmdId = 1 ifTrue: [
			current := OrderedCollection new.
			parts add: current.
			count timesRepeat: [
				x := x + (self zigzag: (anArray at: pos)). pos := pos + 1.
				y := y + (self zigzag: (anArray at: pos)). pos := pos + 1.
				current add: x @ y ] ].
		cmdId = 2 ifTrue: [
			count timesRepeat: [
				x := x + (self zigzag: (anArray at: pos)). pos := pos + 1.
				y := y + (self zigzag: (anArray at: pos)). pos := pos + 1.
				current add: x @ y ] ].
		"cmdId 7 = ClosePath: nothing to do" ].
	^ parts! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
parseValue: aByteArray
	| stream |
	stream := aByteArray readStream.
	[ stream atEnd ] whileFalse: [
		| tag field wire |
		tag := self readVarint: stream.
		field := tag >> 3.
		wire := tag bitAnd: 7.
		field = 1 ifTrue: [ ^ self utf8String: (self readBytes: stream) ].
		field = 4 ifTrue: [ ^ self readVarint: stream ].
		field = 5 ifTrue: [ ^ self readVarint: stream ].
		field = 6 ifTrue: [ ^ self zigzag: (self readVarint: stream) ].
		field = 7 ifTrue: [ ^ (self readVarint: stream) = 1 ].
		wire = 2 ifTrue: [ self skipBytes: stream ] ifFalse: [ self skipField: stream wire: wire ] ].
	^ nil! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
readBytes: stream
	| len |
	len := self readVarint: stream.
	^ stream next: len! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
readPackedVarints: aByteArray
	| stream result |
	stream := aByteArray readStream.
	result := OrderedCollection new.
	[ stream atEnd ] whileFalse: [ result add: (self readVarint: stream) ].
	^ result! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
readVarint: stream
	| result shift byte |
	result := 0. shift := 0.
	[ byte := stream next.
	  (byte bitAnd: 128) = 0 ] whileFalse: [
		result := result bitOr: ((byte bitAnd: 127) << shift).
		shift := shift + 7 ].
	result := result bitOr: (byte << shift).
	^ result! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
skipBytes: stream
	self readBytes: stream! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
skipField: stream wire: wire
	wire = 0 ifTrue: [ ^ self readVarint: stream ].
	wire = 1 ifTrue: [ ^ stream skip: 8 ].
	wire = 5 ifTrue: [ ^ stream skip: 4 ].
	^ 0! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
tagsFrom: rawTags keys: keys values: values
	| dict i k v |
	dict := Dictionary new.
	i := 1.
	[ i < rawTags size ] whileTrue: [
		k := rawTags at: i.
		v := rawTags at: i + 1.
		dict at: (keys at: k + 1) put: (values at: v + 1).
		i := i + 2 ].
	^ dict! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
utf8String: aByteArray
	^ String fromUtf8Bytes: aByteArray! !

!GeoMapVectorTile class methodsFor: 'private' stamp: 'hlsf 31/Dec/2026, 2:49:35 pm (UTC)'!
zigzag: n
	^ (n >> 1) bitXor: (0 - (n bitAnd: 1))! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
addPlace: aGeoMapPlace
	places add: aGeoMapPlace.
	self triggerEvent: #changedGeoMap.
	^ aGeoMapPlace! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
center
	"latitude@longitude Point at the center of the map"
	^ center ifNil: [self computeCenter]! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
center: aPoint
	center := aPoint! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
layer
	^ layer! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
layer: aSymbol
	layer := aSymbol! !

!GeoMapModel methodsFor: 'accessing' stamp: 'Dr. Geo User 5/Dec/2026, 11:08:50 am (UTC)'!
markerColor
	^ markerColor ifNil: [Color red]! !

!GeoMapModel methodsFor: 'accessing' stamp: 'Dr. Geo User 5/Dec/2026, 11:08:50 am (UTC)'!
markerColor: aColor
	markerColor := aColor! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
places
	^ places! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
zoom
	^ zoom! !

!GeoMapModel methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
zoom: anInteger
	zoom := anInteger! !

!GeoMapModel methodsFor: 'queries' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
computeCenter
	"Average of the geocoded places, default to the center of France"
	| located |
	located := places select: [:each | each hasCoordinates].
	^ located isEmpty
		ifTrue: [46.6 @ 2.4]
		ifFalse: [
			(located sum: [:each | each latitude]) / located size
			@ ((located sum: [:each | each longitude]) / located size)]! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
metersPerPixel
	"Ground resolution at the center latitude and current zoom, in meters per world pixel"
	^ 156543.03392 * (self center x degreesToRadians cos) / (2 raisedTo: zoom)! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
panByWorldDelta: aPoint
	"Move the map center by aPoint in world pixels at current zoom"
	self panToWorldCenter: (self projectCenter + aPoint)! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
panToWorldCenter: aPoint
	"Set the map center so that world point aPoint (pixels at current zoom) is at the view center"
	| worldSize clamped |
	worldSize := self worldSize.
	clamped := (aPoint max: 0 @ 0) min: worldSize @ worldSize.
	center := self unproject: clamped.
	self triggerEvent: #changedGeoMap! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
project: aGeoMapPlace
	^ self projectLatitude: aGeoMapPlace latitude longitude: aGeoMapPlace longitude! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
projectCenter
	^ self projectLatitude: self center x longitude: self center y! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
projectLatitude: lat longitude: lon
	"Web Mercator projection, answer a Point in world pixels at the current zoom"
	^ self projectLatitude: lat longitude: lon atZoom: zoom! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
projectLatitude: lat longitude: lon atZoom: z
	"Web Mercator projection, answer a Point in world pixels at zoom z"
	| worldSize latRad |
	worldSize := 256 * (2 raisedTo: z).
	latRad := lat degreesToRadians.
	^ ((lon + 180) / 360 * worldSize)
		@ ((1 - ((latRad tan + (latRad cos reciprocal)) ln / Float pi)) / 2 * worldSize)! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
unproject: aPoint
	"Inverse Web Mercator projection: world pixels at current zoom -> latitude@longitude in degrees"
	| worldSize n latRad lon |
	worldSize := self worldSize.
	lon := aPoint x / worldSize * 360 - 180.
	n := Float pi - (2 * Float pi * aPoint y / worldSize).
	latRad := (n sinh) arcTan.
	^ latRad radiansToDegrees @ lon! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
worldBoundsOf: aCollectionOfPlaces atZoom: z
	"Bounding box, in world pixels at zoom z, of the given places"
	^ Rectangle encompassing: (aCollectionOfPlaces collect: [:each |
		self projectLatitude: each latitude longitude: each longitude atZoom: z])! !

!GeoMapModel methodsFor: 'geometry' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
worldSize
	"Size in pixels of the whole world at the current zoom (Web Mercator, 256 px tiles)"
	^ 256 * (2 raisedTo: zoom)! !

!GeoMapModel methodsFor: 'initialization' stamp: 'Dr. Geo User 5/Dec/2026, 11:08:50 am (UTC)'!
initialize
	super initialize.
	places := OrderedCollection new.
	layer := #urban.
	zoom := 5.
	center := nil.
	markerColor := Color red! !

!GeoMapCanvas methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
markerFont
	^ markerFont ifNil: [
		markerFont := FontFamily familyName: FontFamily defaultFamilyName pointSize: 11]! !

!GeoMapCanvas methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
model
	^ presenter model! !

!GeoMapCanvas methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
presenter
	^ presenter! !

!GeoMapCanvas methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
viewScale
	"Zoom factor in [1,2). Kept in a plain ivar, NOT in the morph location scale, so that
	externalize:/internalize: stay pure translations and mouse reference points are true local points."
	^ viewScale ifNil: [1]! !

!GeoMapCanvas methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
viewScale: aNumber
	viewScale := aNumber.
	self redrawNeeded! !

!GeoMapCanvas methodsFor: 'updating' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
centerOnModel
	"The canvas is a fixed-size viewport at 0@0; centering is done via the model center"
	self morphPosition: 0 @ 0! !

!GeoMapCanvas methodsFor: 'updating' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
fitToContainer
	"The canvas is a viewport: it always has the size of its container (the view was resized)"
	| c |
	c := self container.
	c ifNotNil: [self morphExtent ~= c morphExtent ifTrue: [self morphExtent: c morphExtent]]! !

!GeoMapCanvas methodsFor: 'updating' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
updateCanvas
	"The canvas is a viewport: fixed size (the container's), never the huge world size"
	self container ifNotNil: [self morphExtent: self container morphExtent].
	self viewScale: 1.
	self centerOnModel! !

!GeoMapCanvas methodsFor: 'updating' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
updateColor
	self redrawNeeded! !

!GeoMapCanvas methodsFor: 'updating' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
updateWidth
	! !

!GeoMapCanvas methodsFor: 'tiles' stamp: 'hlsf 31/Dec/2026, 5:24:01 pm (UTC)'!
prefetchTiles: anOrderedCollectionOfUrls
	"Fetch the missing tiles in background processes (4 parallel workers, the parallelism
	recommended by tile providers), then redraw when some tile loaded. The prefetching flag is
	always reset (ensure:), so a dying background process cannot block future prefetches.
	Each fetch is individually guarded: an unhandled error in a forked process would open a
	modal Debugger and abort the headless VM.
	Vector (.pbf) tiles go through GeoMapService vectorTileAtUrl:, bitmap tiles through tileAtUrl:."
	| groups done |
	(prefetching == true) ifTrue: [^ self].
	prefetching := true.
	groups := Array new: 4.
	1 to: 4 do: [:i | groups at: i put: OrderedCollection new].
	anOrderedCollectionOfUrls withIndexDo: [:u :i | (groups at: (i - 1) \\ 4 + 1) add: u].
	done := Semaphore new.
	[ [ groups do: [:g |
		[ g do: [:u |
			[ (GeoMapLayer isVectorialUrl: u)
				ifTrue: [(GeoMapService vectorTileAtUrl: u) ifNotNil: [self redrawNeeded]]
				ifFalse: [(GeoMapService tileAtUrl: u) ifNotNil: [self redrawNeeded]] ] on: Error do: [] ].
			done signal ] fork ].
		4 timesRepeat: [done wait] ]
	ensure: [prefetching := false].
	self redrawNeeded ] fork
! !

!GeoMapCanvas methodsFor: 'tiles' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
scaledTile: aForm size: tileSize
	"Answer aForm rescaled to tileSize @ tileSize (bilinear smoothing). Rescaled forms are cached
	per tile; the cache is dropped whenever the canvas scale changes (zoom), so tiles stay sharp."
	cacheScale = self viewScale ifFalse: [
		cacheScale := self viewScale.
		scaledTileCache := nil].
	^ (scaledTileCache ifNil: [scaledTileCache := Dictionary new])
		at: aForm
		ifAbsentPut: [aForm magnify: aForm boundingBox to: tileSize @ tileSize smoothing: 2]! !

!GeoMapCanvas methodsFor: 'tiles' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
tileAtZoom: z x: x y: y
	| url |
	url := GeoMapLayer tileUrlForLayer: (presenter model layer) zoom: z x: x y: y.
	^ url ifNil: [nil] ifNotNil: [GeoMapService tileAtUrl: url]! !

!GeoMapCanvas methodsFor: 'drawing' stamp: 'hlsf 14/Dec/2026, 10:02:36 pm (UTC)'!
drawInfoOn: aCanvas center: cw scale: scale
	| bounds |
	aCanvas drawString: (presenter model title) asUppercase
		atCenterX: self morphExtent x // 2 @ 10
		font: self titleFont
		color: Color black.
	bounds := self fullBoundsInOwner expandBy: 200.
	(presenter model places) do: [:place |
		place hasCoordinates ifTrue: [
			| p c |
			p := (((presenter model) project: place) - cw) * scale + (self morphExtent / 2).
			(bounds containsPoint: p) ifTrue: [
				c := place color ifNil: [presenter model markerColor].
				aCanvas ellipseCenter: p radius: 8 borderWidth: 1 borderColor: Color black fillColor: Color black.
				aCanvas ellipseCenter: p radius: 6 borderWidth: 0 borderColor: c fillColor: c.
				self drawPlaceLabel: place name on: aCanvas at: p + (10 @ -8)]]]! !

!GeoMapCanvas methodsFor: 'drawing' stamp: 'Dr. Geo User 5/Dec/2026, 10:41:22 am (UTC)'!
drawPlaceLabel: aString on: aCanvas at: aPoint
	| font rect |
	font := self markerFont.
	rect := aPoint extent: ((font widthOfString: aString) ceiling + 4) @ ((font ascent + font descent) ceiling + 2).
	aCanvas fillRectangle: (rect insetBy: -2) color: (Color white alpha: 0.75).
	aCanvas drawString: aString at: aPoint font: font color: Color black! !

!GeoMapCanvas methodsFor: 'events' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:44 pm (UTC)'!
mouseMove: event localPosition: localPosition
	"Drag pans the map (via the model center), the canvas itself never moves.
	Also track the place whose name label is under the mouse, to show its balloon."
	| pos |
	hoveredPlace := self placeAtLocalPosition: localPosition.
	event mouseButton1Pressed not ifTrue: [^ self].
	pos := localPosition.
	prevPosition ifNotNil: [
		presenter panByLocalDelta: pos - prevPosition].
	prevPosition := pos! !

!GeoMapCanvas methodsFor: 'initialization' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
initialize
	super initialize.
	self morphExtent: 700 @ 500! !

!GeoMapCanvas methodsFor: 'balloon help' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:44 pm (UTC)'!
balloonText
	"Balloon shown when hovering a place name: the place balloonText (bold name + description)"
	^ hoveredPlace ifNil: [nil] ifNotNil: [:place | place balloonText]! !

!GeoMapCanvas methodsFor: 'balloon help' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:44 pm (UTC)'!
labelBoundsOf: place
	"Rectangle in canvas local coordinates of the place name label background, same layout as in drawOn:"
	| scale cw p font |
	scale := self viewScale.
	cw := presenter model projectCenter.
	p := ((presenter model project: place) - cw) * scale + (self morphExtent / 2).
	font := self markerFont.
	^ ((p + (10 @ -8)) extent: ((font widthOfString: place name) ceiling + 4) @ ((font ascent + font descent) ceiling + 2)) insetBy: -2! !

!GeoMapCanvas methodsFor: 'balloon help' stamp: 'Dr. Geo User 5/Dec/2026, 2:37:44 pm (UTC)'!
placeAtLocalPosition: aPoint
	"Answer the place whose name label is at aPoint in canvas local coordinates, or nil"
	^ (presenter model places)
		detect: [:place | place hasCoordinates and: [(self labelBoundsOf: place) containsPoint: aPoint]]
		ifNone: [nil]! !

!GeoMapCanvas methodsFor: 'persistence' stamp: 'Dr. Geo User 6/Dec/2026, 11:12:46 am (UTC)'!
unsavedAttributes
	^ #(scaledTileCache)! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:53:10 pm (UTC)'!
drawLabelsLayer: aLayer color: c size: n on: aCanvas at: pos size: tileSize zoom: z
	"Point labels (water names...), shown from a given zoom on."
	| tileExtent font |
	z >= 8 ifFalse: [^ self].
	tileExtent := aLayer at: #extent.
	font := self class vectorFonts at: n ifAbsentPut: [FontFamily familyName: FontFamily defaultFamilyName pointSize: n].
	(aLayer at: #features) do: [:f |
		| name pt |
		(f at: #type) = 1 ifTrue: [
			name := (f at: #tags) at: 'name' ifAbsent: [nil].
			name ifNotNil: [
				name := self safeLabel: name.
				pt := self vectorPoint: (f at: #parts) first first tileExtent: tileExtent at: pos size: tileSize.
				aCanvas drawString: name at: (pt - (((font widthOfString: name) / 2) @ (font ascent / 2))) ceiling font: font color: c]]]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 5:24:09 pm (UTC)'!
drawOn: aCanvas
	| z scale cw drawZoom drawScale drawCw n topLeft t0 t1 tileSize missing |
	(GeoMapLayer isVectorial: presenter model layer)
		ifTrue: [
			^ [ self drawVectorialOn: aCanvas ] on: Error do: [:ex |
				"Never let a vector drawing error open a modal Debugger (fatal for the
				headless MCP server): log it and show the plain land background."
				self noteVectorDrawError: ex.
				aCanvas fillRectangle: self localBounds color: self class landColor ]].
	z := presenter model zoom.
	scale := self viewScale.
	cw := presenter model projectCenter.
	drawZoom := ((scale >= 1.5) and: [z < presenter maxZoom]) ifTrue: [z + 1] ifFalse: [z].
	drawScale := scale / (2 raisedTo: (drawZoom - z)).
	drawCw := cw * (2 raisedTo: (drawZoom - z)).
	n := 2 raisedTo: drawZoom.
	aCanvas fillRectangle: self localBounds color: (Color r: 0.62 g: 0.78 b: 0.92).
	topLeft := drawCw - (self morphExtent / (2 * drawScale)).
	t0 := (topLeft / 256) floor max: 0@0.
	t1 := (((topLeft + (self morphExtent / drawScale) - 1) / 256) floor) min: (n-1) asPoint.
	tileSize := (256 * drawScale) ceiling max: 1.
	missing := OrderedCollection new.
	t0 x to: t1 x do: [:tx |
		t0 y to: t1 y do: [:ty |
			| url form scaled pos |
			url := GeoMapLayer tileUrlForLayer: (presenter model layer) zoom: drawZoom x: tx y: ty.
			form := url ifNil: [nil] ifNotNil: [GeoMapService cachedTileAtUrl: url].
			form
				ifNil: [url ifNotNil: [missing add: url]]
				ifNotNil: [
					scaled := self scaledTile: form size: tileSize.
					pos := (((tx * 256 - topLeft x) * drawScale) floor) @ (((ty * 256 - topLeft y) * drawScale) floor).
					aCanvas image: scaled at: pos sourceRect: scaled boundingBox]]].
	missing notEmpty ifTrue: [self prefetchTiles: missing].
	self drawInfoOn: aCanvas center: cw scale: scale
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:53:09 pm (UTC)'!
drawPlacesLayer: aLayer on: aCanvas at: pos size: tileSize zoom: z
	| tileExtent |
	tileExtent := aLayer at: #extent.
	(aLayer at: #features) do: [:f |
		| cls name font pt labelPos |
		(f at: #type) = 1 ifTrue: [
			cls := (f at: #tags) at: 'class' ifAbsent: [''].
			(self showPlaceClass: cls atZoom: z) ifTrue: [
				name := (f at: #tags) at: 'name' ifAbsent: [nil].
				name ifNotNil: [
					name := self safeLabel: name.
					font := self placeFontFor: cls.
					pt := self vectorPoint: (f at: #parts) first first tileExtent: tileExtent at: pos size: tileSize.
					labelPos := (pt - (((font widthOfString: name) / 2) @ (font ascent / 2))) ceiling.
					aCanvas drawString: name at: labelPos font: font color: self class labelColor]]]]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:52 pm (UTC)'!
drawRoadsLayer: aLayer on: aCanvas at: pos size: tileSize zoom: z
	| tileExtent s |
	tileExtent := aLayer at: #extent.
	s := tileSize / 256.
	(aLayer at: #features) do: [:f |
		| cls w c |
		(f at: #type) = 2 ifTrue: [
			cls := (f at: #tags) at: 'class' ifAbsent: [''].
			w := ((self roadWidthFor: cls) * s) max: 0.5.
			c := self roadColorFor: cls.
			self strokeVectorFeature: f color: c width: w tileExtent: tileExtent on: aCanvas at: pos size: tileSize]]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:26 pm (UTC)'!
drawVectorLayer: aLayer on: aCanvas at: pos size: tileSize zoom: z
	"Dispatch one parsed layer to its topographic-style renderer."
	| name s |
	name := aLayer at: #name.
	s := tileSize / 256.
	name = 'water' ifTrue: [
		^ self fillVectorLayer: aLayer color: self class waterColor strokeColor: self class waterStrokeColor width: (0.8 * s) on: aCanvas at: pos size: tileSize].
	name = 'waterway' ifTrue: [
		^ self strokeVectorLayer: aLayer color: self class waterColor width: (1.2 * s max: 0.5) on: aCanvas at: pos size: tileSize].
	name = 'park' ifTrue: [
		^ self fillVectorLayer: aLayer color: self class parkColor strokeColor: nil width: 0 on: aCanvas at: pos size: tileSize].
	name = 'landcover' ifTrue: [
		^ self fillVectorLayer: aLayer color: self class forestColor strokeColor: nil width: 0 on: aCanvas at: pos size: tileSize].
	name = 'landuse' ifTrue: [
		^ self fillVectorLayer: aLayer color: self class landuseColor strokeColor: nil width: 0 on: aCanvas at: pos size: tileSize].
	name = 'boundary' ifTrue: [
		^ self strokeVectorLayer: aLayer color: self class boundaryColor width: (1.0 * s max: 0.5) on: aCanvas at: pos size: tileSize].
	name = 'building' ifTrue: [
		z >= 13 ifTrue: [
			^ self fillVectorLayer: aLayer color: self class buildingColor strokeColor: self class buildingStrokeColor width: (0.5 * s) on: aCanvas at: pos size: tileSize].
		^ self].
	name = 'transportation' ifTrue: [
		^ self drawRoadsLayer: aLayer on: aCanvas at: pos size: tileSize zoom: z].
	name = 'place' ifTrue: [
		^ self drawPlacesLayer: aLayer on: aCanvas at: pos size: tileSize zoom: z].
	name = 'water_name' ifTrue: [
		^ self drawLabelsLayer: aLayer color: self class waterLabelColor size: 9 on: aCanvas at: pos size: tileSize zoom: z].
	^ self
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:26 pm (UTC)'!
drawVectorTile: aTile on: aCanvas at: pos size: tileSize zoom: z
	"Draw one parsed vector tile at pos (canvas coordinates), scaled to tileSize pixels."
	aCanvas fillRectangle: (pos extent: tileSize @ tileSize) color: self class landColor.
	#('landuse' 'park' 'landcover' 'water' 'boundary' 'building' 'waterway' 'transportation' 'place' 'water_name') do: [:layerName |
		| layer |
		layer := aTile layerNamed: layerName ifAbsent: [nil].
		layer ifNotNil: [self drawVectorLayer: layer on: aCanvas at: pos size: tileSize zoom: z]]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 5:24:09 pm (UTC)'!
drawVectorialOn: aCanvas
	"Render the vector (.pbf) tile layer. Geometry is computed at the display zoom exactly like
	the bitmap renderer, but tiles are fetched at tileZoom = min(drawZoom, maxTileZoomForLayer):
	beyond that level, parent tiles are over-zoomed (magnified), so tileSize never explodes.
	cw is kept an integer Point (//, never * Fraction) so downstream drawing never sees Fractions."
	| zReal z scale cw drawZoom drawScale drawCw n topLeft t0 t1 tileSize missing layer tileZoom shift |
	zReal := presenter model zoom.
	z := zReal min: 15.
	scale := self viewScale.
	cw := (z < zReal)
		ifTrue: [
			| f |
			f := 2 raisedTo: (zReal - z).
			((presenter model projectCenter x // f) @ ((presenter model projectCenter y // f)))]
		ifFalse: [ presenter model projectCenter ].
	layer := presenter model layer.
	drawZoom := ((scale >= 1.5) and: [z < presenter effectiveMaxZoom]) ifTrue: [z + 1] ifFalse: [z].
	tileZoom := (GeoMapLayer maxZoomFor: layer) min: drawZoom.
	shift := (drawZoom - tileZoom) max: 0.
	drawScale := scale / (2 raisedTo: (drawZoom - z)).
	drawCw := cw * (2 raisedTo: (drawZoom - z)).
	n := 2 raisedTo: drawZoom.
	aCanvas fillRectangle: self localBounds color: self class landColor.
	topLeft := drawCw - (self morphExtent / (2 * drawScale)).
	t0 := (topLeft / 256) floor max: 0@0.
	t1 := (((topLeft + (self morphExtent / drawScale) - 1) / 256) floor) min: (n-1) asPoint.
	tileSize := (256 * drawScale) ceiling max: 1.
	missing := OrderedCollection new.
	t0 x to: t1 x do: [:tx |
		t0 y to: t1 y do: [:ty |
			| sx sy url tile pos form scaled srcSize |
			sx := tx >> shift.
			sy := ty >> shift.
			url := GeoMapLayer tileUrlForLayer: layer zoom: tileZoom x: sx y: sy.
			tile := url ifNil: [nil] ifNotNil: [GeoMapService cachedVectorTileAtUrl: url].
			tile
				ifNil: [url ifNotNil: [missing add: url]]
				ifNotNil: [
					srcSize := (256 * (2 raisedTo: shift) * drawScale) ceiling max: 1.
					pos := ((((sx * 256 * (2 raisedTo: shift)) - topLeft x) * drawScale) floor)
						@ ((((sy * 256 * (2 raisedTo: shift)) - topLeft y) * drawScale) floor).
					form := self vectorTileForm: tile url: url zoom: tileZoom.
					scaled := self scaledTile: form size: srcSize.
					aCanvas image: scaled at: pos sourceRect: scaled boundingBox]]].
	missing notEmpty ifTrue: [self prefetchTiles: missing].
	self drawInfoOn: aCanvas center: cw scale: scale
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:27 pm (UTC)'!
fillVectorLayer: aLayer color: fillC strokeColor: strokeC width: w on: aCanvas at: pos size: tileSize
	"Fill the polygon features (type 3) of aLayer. strokeC nil means fill only."
	| tileExtent |
	tileExtent := aLayer at: #extent.
	(aLayer at: #features) do: [:f |
		(f at: #type) = 3 ifTrue: [
			strokeC ifNil: [
				aCanvas fillColor: fillC do: [:c |
					(f at: #parts) do: [:ring |
						ring size > 2 ifTrue: [
							c moveTo: (self vectorPoint: ring first tileExtent: tileExtent at: pos size: tileSize).
							ring allButFirst do: [:p | c lineTo: (self vectorPoint: p tileExtent: tileExtent at: pos size: tileSize)].
							c closePath]]]]
			ifNotNil: [
				aCanvas strokeWidth: w color: strokeC fillColor: fillC do: [:c |
					(f at: #parts) do: [:ring |
						ring size > 2 ifTrue: [
							c moveTo: (self vectorPoint: ring first tileExtent: tileExtent at: pos size: tileSize).
							ring allButFirst do: [:p | c lineTo: (self vectorPoint: p tileExtent: tileExtent at: pos size: tileSize)].
							c closePath]]]]]]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 5:24:08 pm (UTC)'!
noteVectorDrawError: anException
	"Record a vector drawing error in a global instead of letting it open a modal Debugger
	(which aborts the headless MCP server). Inspect with: Smalltalk at: #GeoMapVectorDrawErrors"
	| errors |
	errors := Smalltalk at: #GeoMapVectorDrawErrors ifAbsentPut: [OrderedCollection new].
	errors size > 50 ifTrue: [errors removeFirst].
	errors addLast: anException.
	^ anException
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:54 pm (UTC)'!
placeFontFor: aClass
	| size |
	size := 9.
	aClass = 'country' ifTrue: [size := 14].
	aClass = 'city' ifTrue: [size := 13].
	aClass = 'town' ifTrue: [size := 11].
	aClass = 'village' ifTrue: [size := 9].
	aClass = 'hamlet' ifTrue: [size := 8].
	aClass = 'suburb' ifTrue: [size := 9].
	^ self class vectorFonts at: size ifAbsentPut: [FontFamily familyName: FontFamily defaultFamilyName pointSize: size]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 2:59:51 pm (UTC)'!
roadColorFor: aClass
	"Topographic-paper road colors by transportation class."
	aClass = 'motorway' ifTrue: [^ Color r: 0.85 g: 0.32 b: 0.28].
	aClass = 'trunk' ifTrue: [^ Color r: 0.88 g: 0.42 b: 0.30].
	aClass = 'primary' ifTrue: [^ Color r: 0.95 g: 0.62 b: 0.20].
	aClass = 'secondary' ifTrue: [^ Color r: 0.98 g: 0.80 b: 0.40].
	^ Color r: 0.99 g: 0.98 b: 0.95
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 2:59:51 pm (UTC)'!
roadWidthFor: aClass
	"Base stroke width in 256-px tile units, by OpenFreeMap transportation class."
	aClass = 'motorway' ifTrue: [^ 2.6].
	aClass = 'trunk' ifTrue: [^ 2.2].
	aClass = 'primary' ifTrue: [^ 1.8].
	aClass = 'secondary' ifTrue: [^ 1.5].
	aClass = 'tertiary' ifTrue: [^ 1.2].
	aClass = 'residential' ifTrue: [^ 1.0].
	aClass = 'unclassified' ifTrue: [^ 1.0].
	aClass = 'service' ifTrue: [^ 0.8].
	aClass = 'path' ifTrue: [^ 0.6].
	^ 0.8
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 5:03:13 pm (UTC)'!
safeLabel: aString
	"Answer a ByteString safe to draw: characters above U+00FF are replaced by $?,
	so no UnicodeString ever reaches the text renderer (Character>>highBit crash)."
	| out |
	out := WriteStream on: (ByteString new: aString size).
	aString do: [:c |
		out nextPut: (c codePoint > 255 ifTrue: [$?] ifFalse: [c])].
	^ out contents
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:53 pm (UTC)'!
showPlaceClass: aClass atZoom: z
	"Which place classes get a label at this zoom."
	aClass = 'country' ifTrue: [^ z < 6].
	aClass = 'city' ifTrue: [^ z < 8].
	aClass = 'town' ifTrue: [^ z < 10].
	aClass = 'village' ifTrue: [^ z < 12].
	aClass = 'hamlet' ifTrue: [^ z >= 10].
	aClass = 'suburb' ifTrue: [^ z >= 9].
	^ false
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:52 pm (UTC)'!
strokeVectorFeature: aFeature color: c width: w tileExtent: tileExtent on: aCanvas at: pos size: tileSize
	"Stroke one line feature (type 2)."
	(aFeature at: #parts) do: [:line |
		line size > 1 ifTrue: [
			aCanvas strokeWidth: w color: c do: [:cv |
				cv moveTo: (self vectorPoint: line first tileExtent: tileExtent at: pos size: tileSize).
				line allButFirst do: [:p | cv lineTo: (self vectorPoint: p tileExtent: tileExtent at: pos size: tileSize)]]]]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:00:51 pm (UTC)'!
strokeVectorLayer: aLayer color: c width: w on: aCanvas at: pos size: tileSize
	"Stroke the line features (type 2) of aLayer."
	| tileExtent |
	tileExtent := aLayer at: #extent.
	(aLayer at: #features) do: [:f |
		(f at: #type) = 2 ifTrue: [
			(f at: #parts) do: [:line |
				line size > 1 ifTrue: [
					aCanvas strokeWidth: w color: c do: [:cv |
						cv moveTo: (self vectorPoint: line first tileExtent: tileExtent at: pos size: tileSize).
						line allButFirst do: [:p | cv lineTo: (self vectorPoint: p tileExtent: tileExtent at: pos size: tileSize)]]]]]]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 5:24:10 pm (UTC)'!
vectorPoint: aPoint tileExtent: tileExtent at: pos size: tileSize
	"Convert a point in tile units to canvas pixels: pos is the tile origin on the canvas.
	The result is rounded to an integer point and clamped to a generous window around the
	tile (the canvas clips anyway). This protects the VectorEngine plugin, which segfaults
	the whole VM on extreme or non-finite coordinates (bad varints in some world tiles)."
	| s x y |
	tileExtent ifNil: [^ pos].
	s := tileSize / tileExtent.
	x := aPoint x * s.
	y := aPoint y * s.
	((x >= -65536) and: [x <= 131072]) ifFalse: [x := 0].
	((y >= -65536) and: [y <= 131072]) ifFalse: [y := 0].
	^ (pos x + x rounded) @ (pos y + y rounded)
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 3:24:05 pm (UTC)'!
vectorTileForm: aTile url: aUrl size: tileSize zoom: z
	"Answer a Form of tileSize@tileSize holding the tile rendered once with the vector style.
	Cached per url; the cache is dropped whenever tileSize changes (zoom), so tiles stay sharp."
	cacheTileSize = tileSize ifFalse: [
		cacheTileSize := tileSize.
		vectorFormCache := nil].
	^ (vectorFormCache ifNil: [vectorFormCache := Dictionary new])
		at: aUrl
		ifAbsentPut: [
			| form vc |
			form := Form extent: tileSize @ tileSize depth: 32.
			vc := VectorCanvas onForm: form.
			self drawVectorTile: aTile on: vc at: 0@0 size: tileSize zoom: z.
			form]
! !

!GeoMapCanvas methodsFor: 'vectorial tiles' stamp: 'hlsf 31/Dec/2026, 5:50:48 pm (UTC)'!
vectorTileForm: aTile url: aUrl zoom: z
	"Answer a 256x256 Form holding the tile rendered once with the vector style.
	Cached per url and never invalidated: at display time the Form is only magnified
	(scaledTile:size:), so zooming never re-renders the vector content.
	IMPORTANT: rendering uses the pure-Smalltalk VectorEngineWholePixel, NOT the C++
	VectorEnginePlugin. The plugin holds static state that gets corrupted by the many
	offscreen tile renders (whole VM segfault on zoom). A rendering error leaves a
	plain land-colored Form instead of breaking the UI."
	^ (vectorFormCache ifNil: [vectorFormCache := Dictionary new])
		at: aUrl
		ifAbsentPut: [
			| form vc engine |
			form := Form extent: 256@256 depth: 32.
			engine := VectorEngineWholePixel onForm: form subPixelAntiAliasing: false.
			vc := VectorCanvas basicNew.
			vc setVectorEngine: engine.
			vc fillRectangle: form boundingBox color: GeoMapCanvas landColor.
			[ self drawVectorTile: aTile on: vc at: 0@0 size: 256 zoom: z ] on: Error do: [].
			form]
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:56 pm (UTC)'!
boundaryColor
	^ Color r: 0.50 g: 0.47 b: 0.45
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:55 pm (UTC)'!
buildingColor
	^ Color r: 0.82 g: 0.80 b: 0.77
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:55 pm (UTC)'!
buildingStrokeColor
	^ Color r: 0.58 g: 0.56 b: 0.53
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:54 pm (UTC)'!
forestColor
	^ Color r: 0.74 g: 0.86 b: 0.58
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:56 pm (UTC)'!
labelColor
	^ Color r: 0.12 g: 0.12 b: 0.18
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:52 pm (UTC)'!
landColor
	^ Color r: 0.98 g: 0.96 b: 0.90
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:54 pm (UTC)'!
landuseColor
	^ Color r: 0.93 g: 0.91 b: 0.86
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:53 pm (UTC)'!
parkColor
	^ Color r: 0.78 g: 0.88 b: 0.62
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:57 pm (UTC)'!
vectorFonts
	^ vectorFonts ifNil: [vectorFonts := Dictionary new]
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:52 pm (UTC)'!
waterColor
	^ Color r: 0.62 g: 0.80 b: 0.89
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:57 pm (UTC)'!
waterLabelColor
	^ Color r: 0.28 g: 0.48 b: 0.62
! !

!GeoMapCanvas class methodsFor: 'vectorial style' stamp: 'hlsf 31/Dec/2026, 2:58:53 pm (UTC)'!
waterStrokeColor
	^ Color r: 0.50 g: 0.70 b: 0.80
! !

!GeoMapScaleBar methodsFor: 'drawing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
drawOn: aCanvas
	| view model canvas scale metersPerPixelScreen lengths chosen width label font attribution |
	view := self owner.
	view ifNil: [^ self].
	model := view presenter model.
	canvas := view canvas.
	scale := canvas viewScale.
	metersPerPixelScreen := model metersPerPixel / scale.
	lengths := #(1 2 5 10 20 50 100 200 500 1000 2000 5000 10000 20000 50000 100000 200000 500000 1000000 2000000 5000000 10000000 20000000).
	chosen := lengths reverse
		detect: [:m | (m / metersPerPixelScreen) between: 40 and: 130]
		ifNone: [lengths last].
	width := chosen / metersPerPixelScreen.
	label := chosen >= 1000
		ifTrue: [(chosen / 1000) printString, ' km']
		ifFalse: [chosen printString, ' m'].
	font := FontFamily familyName: FontFamily defaultFamilyName pointSize: 10.
	attribution := GeoMapLayer attributionFor: model layer.
	"background"
	aCanvas fillRectangle: self localBounds color: (Color white alpha: 0.8).
	aCanvas frameRectangle: self localBounds borderWidth: 1 color: (Color black alpha: 0.5).
	"the bar"
	aCanvas fillRectangle: (6 @ (self morphExtent y - 17) corner: (6 + width) @ (self morphExtent y - 10)) color: Color black.
	"labels"
	aCanvas drawString: label
		at: (6 + width + 5) @ (self morphExtent y - 23)
		font: font
		color: Color black.
	attribution ifNotNil: [
		aCanvas drawString: attribution
			at: 6 @ 4
			font: (FontFamily familyName: FontFamily defaultFamilyName pointSize: 8)
			color: (Color black alpha: 0.7)]! !

!GeoMapScaleBar methodsFor: 'initialization' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
initialize
	super initialize.
	self morphExtent: 310 @ 36! !

!GeoMapView methodsFor: 'accessing' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
scaleBar
	^ scaleBar! !

!GeoMapView methodsFor: 'initialization' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
installView
	canvas := GeoMapCanvas new presenter: presenter.
	self installViewWith: #(zWheel xWheel yWheel).
	scaleBar := GeoMapScaleBar new.
	self addMorph: scaleBar
		layoutSpec: (LayoutEdgesSpec
			tlEdgesWeight: 0@1 offset: 10 @ -46
			brEdgesWeight: 0@1 offset: 320 @ -10)! !

!GeoMapView methodsFor: 'initialization' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
noteNewOwner: aMorph
	"First time in a world: size the viewport and auto-fit to the places.
	On later re-attachments (the view is moved around), keep the current zoom and
	centering: only re-sync the canvas size with its container."
	UISupervisor whenUIinSafeState: [
		(opened == true)
			ifTrue: [canvas fitToContainer]
			ifFalse: [
				opened := true.
				canvas updateCanvas.
				presenter fitToPlaces]]! !

!GeoMapView methodsFor: 'layout' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
layoutSubmorphs
	"The view was resized: after laying out the submorphs, the canvas viewport takes the new container size"
	super layoutSubmorphs.
	canvas ifNotNil: [canvas fitToContainer]! !
GeoMapLayer initialize!
