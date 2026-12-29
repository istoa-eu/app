'From Cuis7.11 [latest update: #8456] on 29 December 2026 at 12:36:01 pm'!
'Description A DKM to display a geographic map of a zone with named places, rendered with OpenStreetMap tiles.'!
!provides: 'DKM-Geo-Map' '1.1.2'!
!requires: 'UI-Widgets' '1.75.0' '1.*.*'!
!requires: 'DKM-Core' '1.25.0' '1.*.*'!
!requires: 'WebClient' '1.39.0' '1.*.*'!
!requires: 'JSON' '1.0.0' '1.*.*'!
SystemOrganization addCategory: #'DKM-Geo-Map-Test'!
SystemOrganization addCategory: #'DKM-Geo-Map'!


!classDefinition: #GeoMap category: #'DKM-Geo-Map'!
DKMCanvasPresenter subclass: #GeoMap
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMap class' category: #'DKM-Geo-Map'!
GeoMap class
	instanceVariableNames: ''!

!classDefinition: #GeoMapLayer category: #'DKM-Geo-Map'!
Object subclass: #GeoMapLayer
	instanceVariableNames: ''
	classVariableNames: 'Layers'
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMapLayer class' category: #'DKM-Geo-Map'!
GeoMapLayer class
	instanceVariableNames: ''!

!classDefinition: #GeoMapPlace category: #'DKM-Geo-Map'!
Object subclass: #GeoMapPlace
	instanceVariableNames: 'name latitude longitude color description'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMapPlace class' category: #'DKM-Geo-Map'!
GeoMapPlace class
	instanceVariableNames: ''!

!classDefinition: #GeoMapService category: #'DKM-Geo-Map'!
Object subclass: #GeoMapService
	instanceVariableNames: ''
	classVariableNames: 'TileCache'
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMapService class' category: #'DKM-Geo-Map'!
GeoMapService class
	instanceVariableNames: ''!

!classDefinition: #GeoMapModel category: #'DKM-Geo-Map'!
DKMCanvasModel subclass: #GeoMapModel
	instanceVariableNames: 'places layer zoom center markerColor'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMapModel class' category: #'DKM-Geo-Map'!
GeoMapModel class
	instanceVariableNames: ''!

!classDefinition: #GeoMapCanvas category: #'DKM-Geo-Map'!
DKMCanvas subclass: #GeoMapCanvas
	instanceVariableNames: 'markerFont scaledTileCache cacheScale viewScale prefetching hoveredPlace'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMapCanvas class' category: #'DKM-Geo-Map'!
GeoMapCanvas class
	instanceVariableNames: ''!

!classDefinition: #GeoMapScaleBar category: #'DKM-Geo-Map'!
BoxMorph subclass: #GeoMapScaleBar
	instanceVariableNames: ''
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMapScaleBar class' category: #'DKM-Geo-Map'!
GeoMapScaleBar class
	instanceVariableNames: ''!

!classDefinition: #GeoMapView category: #'DKM-Geo-Map'!
DKMCanvasView subclass: #GeoMapView
	instanceVariableNames: 'scaleBar opened'
	classVariableNames: ''
	poolDictionaries: ''
	category: 'DKM-Geo-Map'!
!classDefinition: 'GeoMapView class' category: #'DKM-Geo-Map'!
GeoMapView class
	instanceVariableNames: ''!


!GeoMap commentStamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
The presenter of a geographic map DKM.

Instance creation and DSL script:

	GeoMap title: ''Carte de France'' ::
		layer: #topographic;
		addPlace: ''Paris'';
		addPlace: ''Lyon'';
		addPlace: ''Marseille'';
		addPlace: ''Bordeaux'' at: 44.84 @ -0.58;
		view

At opening, the map is automatically scaled and centered to cover all the designated places.

The map is rendered with OpenStreetMap tiles. Named places are geocoded with the Nominatim service, or can be given explicit coordinates with #addPlace:at: (latitude@longitude).!

!GeoMapLayer commentStamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
Registry of the tile layers. Class side holds a Dictionary mapping a layer Symbol to an Array (urlTemplate attribution). The urlTemplate contains the {z} {x} {y} placeholders of the slippy map tilenames convention.!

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

!GeoMap methodsFor: 'DSL' stamp: 'Dr. Geo User 5/Dec/2026, 6:22:05 pm (UTC)'!
layer: aSymbol
	"Set the tile layer, e.g. #urban #topographic #satellite #humanitarian, or a custom one registered with #layer:url:attribution:"
	model layer: aSymbol.
	self refresh.
	^ self! !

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

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
view
	view canvas updateCanvas.
	^ super view! !

!GeoMap methodsFor: 'DSL' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
zoom: anInteger
	"Set the OSM zoom level"
	model zoom: anInteger.
	view canvas updateCanvas.
	^ self! !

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

!GeoMap methodsFor: 'callback ui' stamp: 'hlsf 3/Dec/2026, 10:00:00 am (UTC)'!
zoomAction: increment at: referencePoint
	"Zoom the map: scale smoothly in [1, 2), and when the scale crosses a power-of-two boundary,
	change the OSM tile level (model zoom) so that fresh tiles are fetched at the new level.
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
	[newScale >= 2 and: [newZoom < self maxZoom]] whileTrue: [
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
	view scaleBar ifNotNil: [:bar | bar redrawNeeded]! !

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

!GeoMap class methodsFor: 'DKM' stamp: 'hlsf 29/Dec/2026, 11:35:07 am (UTC)'!
codeSample
	^ 'GeoMap title: ''Carte de Suisse'' ::
	layer: #topographic;
	addPlace: ''Geneve'';
	addPlace: ''Neuchatel'';
	addPlace: ''Berne'' color: Color yellow;
	addPlace: ''Basel'';
	addPlace: ''Lugano'';
	addPlace: ''Zurich'';
	view'
"At opening, the map automatically fits all the places in the view."! !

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

!GeoMapLayer class methodsFor: 'class initialization' stamp: 'Dr. Geo User 5/Dec/2026, 6:14:53 pm (UTC)'!
registerDefaults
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
			attribution: '© Humanitarian OpenStreetMap Team'! !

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

!GeoMapCanvas methodsFor: 'tiles' stamp: 'Dr. Geo User 5/Dec/2026, 5:59:42 pm (UTC)'!
prefetchTiles: anOrderedCollectionOfUrls
	"Fetch the missing tiles in a background process, then redraw (only if some tile loaded,
	so a persistently failing tile does not cause a redraw loop). The prefetching flag is
	always reset (ensure:), so a dying background process cannot block future prefetches."
	| fetched |
	(prefetching == true) ifTrue: [^ self].
	prefetching := true.
	[ [ anOrderedCollectionOfUrls
		do: [:u |
			fetched := false.
			(GeoMapService tileAtUrl: u) ifNotNil: [fetched := true] ]
		separatedBy: [fetched ifTrue: [self redrawNeeded] ] ]
	ensure: [prefetching := false].
		self redrawNeeded ] fork! !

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

!GeoMapCanvas methodsFor: 'drawing' stamp: 'hlsf 14/Dec/2026, 9:58:44 pm (UTC)'!
drawOn: aCanvas
	| z scale cw drawZoom drawScale drawCw n topLeft t0 t1 tileSize missing |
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
	self drawInfoOn: aCanvas center: cw scale: scale! !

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
