"
I am a straight line between two points, in the coordinates of my element.

### Responsibility
- Know my start (`from`) and end (`to`) points; they do not change when the extent of the element changes.
- Build an open path, so I have caps and no joins: the border of the element draws me, the background has nothing to fill.
- Answer the rectangle around my two points as my bounds, and contain the points closer to the line than half the border width.

### Collaborators
- `BlPolylineGeometry` goes through more than two points; `BlBezierCurveGeometry` and `BlSigmoidGeometry` draw curves.
- `BlSvgConverter` uses me for the `line` elements of SVG documents.

### Public API
```
BlLineGeometry from: 10 @ 10 to: 90 @ 60.
aLine from: 0 @ 0; to: 100 @ 100.
anElement geometry: (BlLineGeometry from: 0 @ 0 to: 100 @ 50); border: (BlBorder paint: Color black width: 2).
```
See `BlLineGeometry class >> #exampleDiagonal`.

### Implementation Points
- `matchExtent:` only stores the extent; the points stay where they are.
- Two lines are equal when they have the same points.

**Instance Variables**
- from: my start point.
- to: my end point.
"
Class {
	#name : #BlLineGeometry,
	#superclass : #BlElementVectorGeometry,
	#instVars : [
		'from',
		'to'
	],
	#category : #'Bloc-Basic-Geometry'
}

{ #category : #examples }
BlLineGeometry class >> exampleDiagonal [
	"Answer a straight line from 10@10 to 90@60, in the coordinates of its element."

	<sampleInstance>
	^ self from: 10 @ 10 to: 90 @ 60
]

{ #category : #'instance creation' }
BlLineGeometry class >> from: aFromPoint to: aToPoint [
	<return: #BlLineGeometry>
	
	^ self new from: aFromPoint to: aToPoint
]

{ #category : #comparing }
BlLineGeometry >> = anObject [

	self == anObject ifTrue: [ ^ true ].
	self class = anObject class ifFalse: [ ^ false ].
	^ self from = anObject from and: [ self to = anObject to ]
]

{ #category : #'geometry testing' }
BlLineGeometry >> containsPoint: aPoint alreadyInGeometryBoundsOf: aBlElement [
	"Answer whether aPoint is contained by this geometry"

	^ aPoint
		onLineFrom: from
		to: to
		within: aBlElement border width / 2
]

{ #category : #accessing }
BlLineGeometry >> from [
	"Return start location of the line in owner element's local coordinate system"
	<return: #Point>

	^ from
]

{ #category : #accessing }
BlLineGeometry >> from: aPoint [
	self from: aPoint to: to
]

{ #category : #initialization }
BlLineGeometry >> from: aFromPoint to: aToPoint [

	(from = aFromPoint and: [ to = aToPoint ])
		ifFalse: [ self releaseCache ].

	from := aFromPoint.
	to := aToPoint
]

{ #category : #'api - bounds' }
BlLineGeometry >> geometryBounds: aBlBounds [

	^ aBlBounds rectangle: 
		(Rectangle encompassing: { 
			self from.
			self to })
]

{ #category : #testing }
BlLineGeometry >> hasCaps [

	^ true
]

{ #category : #testing }
BlLineGeometry >> hasJoins [

	^ false
]

{ #category : #initialization }
BlLineGeometry >> initialize [
	super initialize.

	from := 0@0.
	to := 0@0
]

{ #category : #geometry }
BlLineGeometry >> matchExtent: aPoint [
	extent := aPoint
]

{ #category : #accessing }
BlLineGeometry >> to [
	"Return end location of the line in owner element's local coordinate system"
	<return: #Point>

	^ to
]

{ #category : #accessing }
BlLineGeometry >> to: aPoint [
	self from: from to: aPoint
]
