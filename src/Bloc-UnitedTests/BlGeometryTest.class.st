"
I test the geometries of Bloc: their equality, the points they contain and their bounds.
My subclasses test one geometry each and also inherit my tests.
"
Class {
	#name : #BlGeometryTest,
	#superclass : #TestCase,
	#category : #'Bloc-UnitedTests-Geometry'
}

{ #category : #testing }
BlGeometryTest class >> shouldInheritSelectors [
	^ true
	
]

{ #category : #'contains tests' }
BlGeometryTest >> test3ElContainsPoint [

	| g c1 c2 |
	c1 := BlElement new
		      extent: 200 @ 100;
		      position: 100 @ 100;
		      background: Color yellow;
		      yourself.

	c2 := BlElement new
		      extent: 400 @ 300;
		      position: 100 @ 100;
		      background: Color red;
		      addChild: c1;
		      yourself.

	g := BlElement new
		     extent: 700 @ 500;
		     position: 0 @ 0;
		     background: Color blue;
		     addChild: c2;
		     yourself.

	g forceLayout.

	self assert: (c1 containsGlobalPoint: 250 @ 250).
	self assert: (c2 containsGlobalPoint: 250 @ 250).
	self assert: (g containsGlobalPoint: 250 @ 250).

	self assert: (c1 containsPoint: 50 @ 50)
]

{ #category : #tests }
BlGeometryTest >> testBezierQuadraticContainsPointsOnTheDrawnCurve [
	"With three control points the curve is drawn as a true quadratic; hit testing must accept points lying on it."
	| geometry element |
	geometry := BlBezierCurveGeometry controlPoints: { 0 @ 0. 50 @ 100. 100 @ 0 }.
	element := BlElement new
		geometry: geometry;
		extent: 100 @ 100;
		border: (BlBorder paint: Color black width: 2);
		yourself.
	#( 0.25 0.5 0.75 ) do: [ :t |
		| pointOnCurve |
		pointOnCurve := ((1 - t) squared * (0 @ 0)) + (2 * (1 - t) * t * (50 @ 100)) + (t squared * (100 @ 0)).
		self assert: (geometry containsPoint: pointOnCurve alreadyInGeometryBoundsOf: element) ]
]

{ #category : #'any bounds tests' }
BlGeometryTest >> testElAnyBounds [

	| g c1 c2 |
	c1 := BlElement new
		      extent: 200 @ 100;
		      position: 100 @ 100;
		      yourself.
	c2 := BlElement new
		      extent: 400 @ 300;
		      position: 100 @ 100;
		      addChild: c1;
		      yourself.
	g := BlElement new
		     extent: 700 @ 500;
		     position: 0 @ 0;
		     addChild: c2;
		     yourself.

	g forceLayout.

	self assert: g positionInSpace equals: 0 @ 0.
	self assert: c2 positionInSpace equals: 100 @ 100.
	self assert: c1 positionInSpace equals: 200 @ 200.

	self
		assert: g geometryBoundsInSpace
		equals: (0 @ 0 corner: 700 @ 500).
	self assert: c2 geometryBounds equals: (0 @ 0 corner: 400 @ 300).
	self assert: c1 geometryBounds equals: (0 @ 0 corner: 200 @ 100).

	self assert: g effectBounds equals: (0 @ 0 corner: 700 @ 500).
	self assert: c2 effectBounds equals: (0 @ 0 corner: 400 @ 300).
	self assert: c1 effectBounds equals: (0 @ 0 corner: 200 @ 100).

	self assert: g boundsInLocal equals: (0 @ 0 corner: 700 @ 500).
	self assert: c2 boundsInLocal equals: (0 @ 0 corner: 400 @ 300).
	self assert: c1 boundsInLocal equals: (0 @ 0 corner: 200 @ 100).

	self
		assert: g bounds inParent asRectangle
		equals: (0 @ 0 corner: 700 @ 500).
	self
		assert: c2 bounds inParent asRectangle
		equals: (100 @ 100 corner: 500 @ 400).
	self
		assert: c1 bounds inParent asRectangle
		equals: (100 @ 100 corner: 300 @ 200).

	self assert: g transformedBounds equals: (0 @ 0 corner: 700 @ 500).
	self assert: c2 transformedBounds equals: (0 @ 0 corner: 400 @ 300).
	self assert: c1 transformedBounds equals: (0 @ 0 corner: 200 @ 100).

	self
		assert: g geometryBoundsInSpace
		equals: (0 @ 0 corner: 700 @ 500).
	self
		assert: c2 geometryBoundsInSpace
		equals: (100 @ 100 corner: 500 @ 400).
	self
		assert: c1 geometryBoundsInSpace
		equals: (200 @ 200 corner: 400 @ 300)
]

{ #category : #'bounds tests' }
BlGeometryTest >> testElLocalAndGlobalBoundsConvertion [

	| g |
	g := BlElement new
		     extent: 100 @ 100;
		     position: 10 @ 10;
		     yourself.

	g forceLayout.

	self assert: g position equals: 10 @ 10.
	self assert: g geometryBounds equals: (0 @ 0 corner: 100 @ 100).
	self
		assert: g geometryBoundsInSpace asRectangle
		equals: (10 @ 10 corner: 110 @ 110).

	self
		assert:
			(g globalBoundsToLocal:
				 (BlBounds origin: 10 @ 10 corner: 110 @ 110)) asRectangle
		equals: g geometryBounds asRectangle.
	"is the same as"
	self
		assert:
			(g localBoundsToGlobal: (BlBounds fromRectangle: g geometryBounds))
				asRectangle
		equals: (10 @ 10 corner: 110 @ 110)
]

{ #category : #'position tests' }
BlGeometryTest >> testElLocalAndGlobalPostionConvertion [

	| g n |
	n := BlElement new
		     extent: 100 @ 100;
		     position: 10 @ 10;
		     yourself.

	g := BlElement new
		     extent: 100 @ 100;
		     position: 10 @ 10;
		     addChild: n;
		     yourself.

	g forceLayout.

	self assert: g position equals: 10 @ 10.
	self assert: n position equals: 10 @ 10.
	self assert: g positionInSpace equals: 10 @ 10.
	self assert: n positionInSpace equals: 20 @ 20.
	self assert: (n parentPointToLocal: n position) equals: 0 @ 0
]

{ #category : #'tx bounds tests' }
BlGeometryTest >> testElTxBounds [

	| g n |
	n := BlElement new
		     extent: 100 @ 100;
		     position: 10 @ 10;
		     yourself.
	g := BlElement new
		     extent: 100 @ 100;
		     position: 10 @ 10;
		     addChild: n;
		     yourself.

	g forceLayout.

	self assert: g position equals: (10 @ 10).
	self assert: n position equals: (10 @ 10).
	self assert: g positionInSpace equals: (10 @ 10).
	self assert: n positionInSpace equals: (20 @ 20).
	self assert: n transformedBounds equals: (0 @ 0 corner: 100 @ 100).
	self assert: g transformedBounds equals: (0 @ 0 corner: 100 @ 100)
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlAnnulusSectorGeometry [

	self
		assert: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 1.0)
		equals: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 1.0).
	self
		deny: (BlAnnulusSectorGeometry new
				 startAngle: 10;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 1.0)
		equals: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 1.0).
	self
		deny: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 80;
				 innerRadius: 0.5;
				 outerRadius: 1.0)
		equals: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 1.0).
	self
		deny: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.6;
				 outerRadius: 1.0)
		equals: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 1.0).
	self
		deny: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 0.9)
		equals: (BlAnnulusSectorGeometry new
				 startAngle: 0;
				 endAngle: 90;
				 innerRadius: 0.5;
				 outerRadius: 1.0)
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlBezierCurveGeometry [

	self
		assert: (BlBezierCurveGeometry controlPoints: {
					 (0 @ 0).
					 (100 @ 100).
					 (0 @ 50) })
		equals: (BlBezierCurveGeometry controlPoints: {
					 (0 @ 0).
					 (100 @ 100).
					 (0 @ 50) }).
	self
		deny: (BlBezierCurveGeometry controlPoints: {
					 (0 @ 0).
					 (100 @ 100).
					 (50 @ 0) })
		equals: (BlBezierCurveGeometry controlPoints: {
					 (0 @ 0).
					 (100 @ 100).
					 (0 @ 50) })
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlCircleGeometry [

	self assert: BlCircleGeometry new equals: BlCircleGeometry new
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlEllipseGeometry [

	self assert: BlEllipseGeometry new equals: BlEllipseGeometry new
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlEmptyGeometry [

	self assert: BlEmptyGeometry new equals: BlEmptyGeometry new
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlLineGeometry [

	self
		assert: (BlLineGeometry from: 0 @ 0 to: 100 @ 100)
		equals: (BlLineGeometry from: 0 @ 0 to: 100 @ 100).
	self
		deny: (BlLineGeometry from: 0 @ 0 to: 100 @ 100)
		equals: (BlLineGeometry from: 0 @ 0 to: 0 @ 100)
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlPolygonGeometry [

	self
		assert: (BlPolygonGeometry vertices: {
					 (0 @ 0).
					 (100 @ 100).
					 (0 @ 50) })
		equals: (BlPolygonGeometry vertices: {
					 (0 @ 0).
					 (100 @ 100).
					 (0 @ 50) }).
	self
		deny: (BlPolygonGeometry vertices: {
					 (0 @ 0).
					 (100 @ 100).
					 (50 @ 0) })
		equals: (BlPolygonGeometry vertices: {
					 (0 @ 0).
					 (100 @ 100).
					 (0 @ 50) })
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlPolylineGeometry [

	self
		assert: (BlPolylineGeometry vertices: {0@0 . 100@100 . 0 @ 50})
		equals: (BlPolylineGeometry vertices: {0@0 . 100@100 . 0 @ 50}).
	self
		deny: (BlPolylineGeometry vertices: {0@0 . 100@100 . 50 @ 0})
		equals: (BlPolylineGeometry vertices: {0@0 . 100@100 . 0 @ 50}).
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlRectangleGeometry [

	self assert: BlRectangleGeometry new equals: BlRectangleGeometry new
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlRoundedRectangleGeometry [

	self assert: (BlRoundedRectangleGeometry cornerRadius: 5) equals: (BlRoundedRectangleGeometry cornerRadius: 5).
	self deny: (BlRoundedRectangleGeometry cornerRadius: 4) equals: (BlRoundedRectangleGeometry cornerRadius: 5)
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlSquareGeometry [

	self assert: BlSquareGeometry new equals: BlSquareGeometry new
]

{ #category : #tests }
BlGeometryTest >> testEqualityBlTriangleGeometry [

	self
		assert: BlTriangleGeometry new beBottom
		equals: BlTriangleGeometry new beBottom.
	self
		assert: BlTriangleGeometry new beLeft
		equals: BlTriangleGeometry new beLeft.
	self
		assert: BlTriangleGeometry new beRight
		equals: BlTriangleGeometry new beRight.
	self
		assert: BlTriangleGeometry new beTop
		equals: BlTriangleGeometry new beTop.

	self
		deny: BlTriangleGeometry new beBottom
		equals: BlTriangleGeometry new beLeft.
	self
		deny: BlTriangleGeometry new beBottom
		equals: BlTriangleGeometry new beRight.
	self
		deny: BlTriangleGeometry new beBottom
		equals: BlTriangleGeometry new beTop.

	self
		deny: BlTriangleGeometry new beLeft
		equals: BlTriangleGeometry new beBottom.
	self
		deny: BlTriangleGeometry new beLeft
		equals: BlTriangleGeometry new beRight.
	self
		deny: BlTriangleGeometry new beLeft
		equals: BlTriangleGeometry new beTop.

	self
		deny: BlTriangleGeometry new beRight
		equals: BlTriangleGeometry new beLeft.
	self
		deny: BlTriangleGeometry new beRight
		equals: BlTriangleGeometry new beBottom.
	self
		deny: BlTriangleGeometry new beRight
		equals: BlTriangleGeometry new beTop.

	self
		deny: BlTriangleGeometry new beTop
		equals: BlTriangleGeometry new beLeft.
	self
		deny: BlTriangleGeometry new beTop
		equals: BlTriangleGeometry new beRight.
	self
		deny: BlTriangleGeometry new beTop
		equals: BlTriangleGeometry new beBottom
]

{ #category : #tests }
BlGeometryTest >> testPolylineVerticesReleaseStrokedBounds [
	"Changing the vertices of a polyline must forget the stroked bounds computed for the previous vertices."

	| geometry element |
	geometry := BlPolylineGeometry vertices: { 10 @ 10. 50 @ 10 }.
	element := BlElement new
		           geometry: geometry;
		           extent: 100 @ 100;
		           border: (BlBorder paint: Color black width: 2);
		           yourself.
	element forceLayout.
	self assert: (geometry strokedBounds: BlBounds new of: element) asRectangle equals: (10 @ 10 corner: 50 @ 10).
	geometry vertices: { 10 @ 10. 90 @ 90 }.
	self assert: (geometry strokedBounds: BlBounds new of: element) asRectangle equals: (10 @ 10 corner: 90 @ 90)
]

{ #category : #tests }
BlGeometryTest >> testSigmoidContainsOnlyPointsNearTheCurve [
	"A sigmoid is an open curve: hit testing accepts points on the stroke and rejects the rest of its bounds."
	| geometry element |
	geometry := BlSigmoidGeometry new from: 0 @ 0 to: 100 @ 100.
	element := BlElement new
		geometry: geometry;
		extent: 100 @ 100;
		border: (BlBorder paint: Color black width: 4);
		yourself.
	self assert: (geometry containsPoint: 50 @ 50 alreadyInGeometryBoundsOf: element).
	self deny: (geometry containsPoint: 90 @ 10 alreadyInGeometryBoundsOf: element).
	self deny: (geometry containsPoint: 10 @ 90 alreadyInGeometryBoundsOf: element)
]

{ #category : #tests }
BlGeometryTest >> testSvgPathContainsPointsInsideItsFill [
	"A closed SVG path contains the points of its filled area and not the points outside it."
	| geometry element |
	geometry := BlSvgPath new pathString: 'M 10 10 L 90 10 L 90 90 L 10 90 Z'.
	element := BlElement new
		geometry: geometry;
		extent: 100 @ 100;
		yourself.
	self assert: (geometry containsPoint: 50 @ 50 alreadyInGeometryBoundsOf: element).
	self deny: (geometry containsPoint: 5 @ 50 alreadyInGeometryBoundsOf: element).
	self deny: (geometry containsPoint: 95 @ 95 alreadyInGeometryBoundsOf: element)
]

{ #category : #tests }
BlGeometryTest >> testSvgPathContainsPointsOnItsStroke [
	"An open SVG path has no area: it contains only the points covered by the element border."
	| geometry element |
	geometry := BlSvgPath new pathString: 'M 10 50 L 90 50'.
	element := BlElement new
		geometry: geometry;
		extent: 100 @ 100;
		border: (BlBorder paint: Color black width: 4);
		yourself.
	self assert: (geometry containsPoint: 50 @ 51 alreadyInGeometryBoundsOf: element).
	self deny: (geometry containsPoint: 50 @ 70 alreadyInGeometryBoundsOf: element)
]

{ #category : #tests }
BlGeometryTest >> testSvgPathIsParsedOnce [
	"The first use of the path string parses it and caches the Cairo path; later uses reuse it."
	| geometry element path |
	geometry := BlSvgPath new pathString: 'M 10 10 L 90 10 L 90 90 L 10 90 Z'.
	element := BlElement new
		geometry: geometry;
		extent: 100 @ 100;
		yourself.
	self assert: geometry pathCache geometryPath isNil.
	geometry containsPoint: 50 @ 50 alreadyInGeometryBoundsOf: element.
	path := geometry pathCache geometryPath.
	self assert: path isNotNil.
	geometry containsPoint: 5 @ 5 alreadyInGeometryBoundsOf: element.
	self assert: geometry pathCache geometryPath identicalTo: path
]

{ #category : #tests }
BlGeometryTest >> testSvgPathStringChangeReleasesCachedPath [
	"Changing the path string releases the cached Cairo path, so the new path is the one hit tested."
	| geometry element |
	geometry := BlSvgPath new pathString: 'M 10 10 L 40 10 L 40 40 L 10 40 Z'.
	element := BlElement new
		geometry: geometry;
		extent: 100 @ 100;
		yourself.
	self assert: (geometry containsPoint: 25 @ 25 alreadyInGeometryBoundsOf: element).
	geometry pathString: 'M 60 60 L 90 60 L 90 90 L 60 90 Z'.
	self assert: geometry pathCache geometryPath isNil.
	self assert: (geometry containsPoint: 75 @ 75 alreadyInGeometryBoundsOf: element).
	self deny: (geometry containsPoint: 25 @ 25 alreadyInGeometryBoundsOf: element)
]

{ #category : #tests }
BlGeometryTest >> testSvgPathUsesItsFillRule [
	"With the even-odd rule the inner square of two nested squares is a hole; with the winding rule it is not."
	| geometry element |
	geometry := BlSvgPath new pathString: 'M 0 0 L 100 0 L 100 100 L 0 100 Z M 25 25 L 75 25 L 75 75 L 25 75 Z'.
	element := BlElement new
		geometry: geometry;
		extent: 100 @ 100;
		yourself.
	geometry useWindingFillRule.
	self assert: (geometry containsPoint: 50 @ 50 alreadyInGeometryBoundsOf: element).
	geometry useEvenOddFillRule.
	self deny: (geometry containsPoint: 50 @ 50 alreadyInGeometryBoundsOf: element).
	self assert: (geometry containsPoint: 10 @ 10 alreadyInGeometryBoundsOf: element)
]
