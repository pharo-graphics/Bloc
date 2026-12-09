"
I show the geometries of Bloc (`BlElementGeometry` and its subclasses, including `BlSvgPath`): each demo is a grid of cells, an element shaped by a geometry above a caption and the class of its geometry.

## Examples

```
BlElementGeometryDemo exampleGeometryKinds.
BlElementGeometryDemo exampleMatchExtent.
BlElementGeometryDemo exampleCircleVersusEllipse.
BlElementGeometryDemo exampleSvgFillRules.
```

## Design Rationale

- I live in `Bloc-Examples` and not on the class side of `BlElementGeometry`, so that `Bloc` does not depend on `Bloc-Text-Elements`, `Bloc-Layout` nor `Bloc-SVG`. The demos that were spread over the geometry subclasses are gathered here, named after the geometry they show (`exampleTriangleOrientations`).
- The `example…` methods of the geometry classes (`BlCircleGeometry exampleCircle`…) stay in `Bloc`: they bring no dependency, and I use them as the content of my cells.
- I am a `BlElement` subclass: each demo is an instance of mine, the grid of cells, created by `on:`.

## Usage

`BlElementGeometryDemo on: aCollectionOfCells` answers a demo showing the cells in rows of at most four; the `instance…` methods build it and the `example…` methods open it in a space. Each demo is a new element, not meant to be reused.
"
Class {
	#name : #BlElementGeometryDemo,
	#superclass : #BlElement,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #'private - demo' }
BlElementGeometryDemo class >> cellFor: anElement caption: aString [
	"Answer anElement in a light gray frame, above aString and the class of its geometry."

	^ self cellFor: anElement caption: aString subtitle: anElement geometry class name
]

{ #category : #'private - demo' }
BlElementGeometryDemo class >> cellFor: anElement caption: aString subtitle: aSubtitleString [
	"Answer anElement in a light gray frame, above aString and aSubtitleString."

	| frame |
	frame := BlElement new
		         layout: BlFrameLayout new;
		         padding: (BlInsets all: 10);
		         border: (BlBorder paint: Color veryLightGray width: 1);
		         constraintsDo: [ :each |
			         each horizontal fitContent.
			         each vertical fitContent ];
		         yourself.
	frame addChild: anElement.
	^ BlElement new
		  layout: (BlLinearLayout vertical interspace: 6);
		  constraintsDo: [ :each |
			  each horizontal fitContent.
			  each vertical fitContent ];
		  addChildren: {
			  frame.
			  (BlTextElement new text: aString asRopedText).
			  (BlTextElement new text: aSubtitleString asRopedText) };
		  yourself
]

{ #category : #'private - demo' }
BlElementGeometryDemo class >> elementFor: aGeometry extent: aPoint [
	"Answer an element of extent aPoint shaped by aGeometry, with the default look of `asElement`:
	a gray border, and a translucent gray background for closed geometries."

	^ aGeometry asElement
		  extent: aPoint;
		  yourself
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleAnnulusSectorAnglesAndRadii [
	"Open a demo of how angles and radii shape an annulus sector."

	<example>
	^ self instanceAnnulusSectorAnglesAndRadii openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleBezierControlPointCounts [
	"Open a demo of Bezier curves with 2, 3 and 4 control points."

	<example>
	^ self instanceBezierControlPointCounts openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleCircleVersusEllipse [
	"Open a demo comparing a circle and an ellipse in an element that is not square."

	<example>
	^ self instanceCircleVersusEllipse openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleGeometryKinds [
	"Open a demo of the sample instance of each geometry of Bloc."

	<example>
	^ self instanceGeometryKinds openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleHistogramOrientations [
	"Open a demo of the four orientations of a histogram."

	<example>
	^ self instanceHistogramOrientations openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleMatchExtent [
	"Open a demo showing that a vector geometry follows the extent of its element."

	<example>
	^ self instanceMatchExtent openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> examplePolylineOpenVersusClosed [
	"Open a demo comparing a polyline and a polygon on the same points."

	<example>
	^ self instancePolylineOpenVersusClosed openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleRoundedPolygonRadius [
	"Open a demo of a triangle with corners rounded by different radii."

	<example>
	^ self instanceRoundedPolygonRadius openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleRoundedRectangleCornerRadii [
	"Open a demo of rounded rectangles with different corner radii."

	<example>
	^ self instanceRoundedRectangleCornerRadii openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleSigmoidSharpnessAndBendingPoint [
	"Open a demo of sigmoids with different sharpness and bending points."

	<example>
	^ self instanceSigmoidSharpnessAndBendingPoint openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleSquareVersusRectangle [
	"Open a demo comparing a square and a rectangle in an element that is not square."

	<example>
	^ self instanceSquareVersusRectangle openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleStadiumExtents [
	"Open a demo of stadiums in wide, tall and square elements."

	<example>
	^ self instanceStadiumExtents openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleSvgFillRules [
	"Open a demo of the winding and even-odd fill rules of an SVG path."

	<example>
	^ self instanceSvgFillRules openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleSvgFilledAndStroked [
	"Open a demo of an SVG path filled, stroked, and both."

	<example>
	^ self instanceSvgFilledAndStroked openInSpace
]

{ #category : #examples }
BlElementGeometryDemo class >> exampleTriangleOrientations [
	"Open a demo of the four orientations of a triangle."

	<example>
	^ self instanceTriangleOrientations openInSpace
]

{ #category : #'private - demo' }
BlElementGeometryDemo class >> geometryKinds [
	"Answer captions associated with the sample geometries shown by #instanceGeometryKinds."

	^ {
		  ('rectangle (default)' -> BlRectangleGeometry exampleRectangle).
		  ('rounded rectangle' -> BlRoundedRectangleGeometry exampleRoundedRectangle).
		  ('ellipse' -> BlEllipseGeometry exampleEllipse).
		  ('circle' -> BlCircleGeometry exampleCircle).
		  ('square' -> BlSquareGeometry exampleSquare).
		  ('stadium' -> BlStadiumGeometry exampleStadium).
		  ('triangle' -> BlTriangleGeometry exampleTriangleTop).
		  ('annulus sector' -> BlAnnulusSectorGeometry exampleAnnulusSector).
		  ('polygon' -> BlPolygonGeometry exampleArrow).
		  ('rounded polygon' -> BlRoundedPolygonGeometry exampleRoundedTriangle).
		  ('histogram' -> BlHistogramGeometry exampleHistogram).
		  ('SVG path' -> BlSvgPath exampleHeart).
		  ('line' -> BlLineGeometry exampleDiagonal).
		  ('polyline' -> BlPolylineGeometry exampleZigZag).
		  ('Bezier curve' -> BlBezierCurveGeometry exampleCubicCurve).
		  ('sigmoid' -> BlSigmoidGeometry exampleSigmoid).
		  ('empty' -> BlEmptyGeometry exampleEmpty) }
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceAnnulusSectorAnglesAndRadii [
	"Answer a demo of how the angles (in degrees, clockwise from the right) and the radii
	(fractions of the half of the smallest side of the element) shape an annulus sector."

	<sampleInstance>
	^ self on: ({
		   ('0 to 270, inner 0.45 (default)' -> BlAnnulusSectorGeometry new).
		   ('0 to 360, inner 0.8' -> (BlAnnulusSectorGeometry new
			     startAngle: 0;
			     endAngle: 360;
			     innerRadius: 0.8;
			     yourself)).
		   ('-90 to 0, inner 0' -> (BlAnnulusSectorGeometry new
			     startAngle: -90;
			     endAngle: 0;
			     innerRadius: 0;
			     yourself)).
		   ('45 to 135, inner 0.5, outer 0.8' -> (BlAnnulusSectorGeometry new
			     startAngle: 45;
			     endAngle: 135;
			     innerRadius: 0.5;
			     outerRadius: 0.8;
			     yourself)) } collect: [ :each | self cellFor: (self elementFor: each value extent: 90 @ 90) caption: each key ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceBezierControlPointCounts [
	"Answer a demo of Bezier curves with 2 control points (a straight line), 3 (a quadratic curve)
	and 4 (a cubic curve). The control points are shown as small red dots."

	<sampleInstance>
	^ self on: ({
		   {
			   (10 @ 60).
			   (90 @ 10) }.
		   {
			   (10 @ 60).
			   (50 @ -20).
			   (90 @ 60) }.
		   BlBezierCurveGeometry exampleCubicCurve controlPoints } collect: [ :points |
			   | curve |
			   curve := self elementFor: (BlBezierCurveGeometry controlPoints: points) extent: 100 @ 70.
			   curve clipChildren: false.
			   points do: [ :each |
				   curve addChild: (BlElement new
					    geometry: BlCircleGeometry new;
					    background: Color red;
					    extent: 6 @ 6;
					    position: each - 3;
					    yourself) ].
			   self cellFor: curve caption: points size printString , ' control points' ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceCircleVersusEllipse [
	"Answer a demo showing that in an element that is not square, a circle is centered with the diameter of the
	smallest side, while an ellipse fills the whole element."

	<sampleInstance>
	^ self on: {
		  (self cellFor: (self elementFor: BlCircleGeometry new extent: 120 @ 60) caption: 'circle in 120 x 60').
		  (self cellFor: (self elementFor: BlEllipseGeometry new extent: 120 @ 60) caption: 'ellipse in 120 x 60') }
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceGeometryKinds [
	"Answer a demo of the sample instance of each geometry of Bloc, given to an element of 100 x 70.
	Closed geometries are filled in translucent gray; open ones (lines and curves) are only stroked."

	<sampleInstance>
	^ self on:
		  (self geometryKinds collect: [ :each | self cellFor: (self elementFor: each value extent: 100 @ 70) caption: each key ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceHistogramOrientations [
	"Answer a demo of the same values with the four orientations of a histogram:
	bars growing upwards (the default), downwards, to the right and to the left."

	<sampleInstance>
	^ self on: ({
		   (#beHorizontal -> [ :histogram | histogram beHorizontal ]).
		   (#beHorizontalInverted -> [ :histogram | histogram beHorizontalInverted ]).
		   (#beVertical -> [ :histogram | histogram beVertical ]).
		   (#beVerticalInverted -> [ :histogram | histogram beVerticalInverted ]) } collect: [ :each |
			   | histogram |
			   histogram := BlHistogramGeometry exampleHistogram.
			   each value value: histogram.
			   self cellFor: (self elementFor: histogram extent: 100 @ 70) caption: each key ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceMatchExtent [
	"Answer a demo showing that a vector geometry follows the extent of its element: the same kinds of geometry
	on elements of 60 x 60, 120 x 60 and 60 x 90. The element sends `matchExtent:` to its geometry
	whenever its extent changes. Geometries defined by points, like polygons, keep their points.
	Each element gets its own copy of the geometry: a geometry keeps the extent of its element."

	<sampleInstance>
	| extents |
	extents := {
		           (60 @ 60).
		           (120 @ 60).
		           (60 @ 90) }.
	^ self on: (({
		    BlEllipseGeometry new.
		    BlTriangleGeometry new.
		    BlStadiumGeometry new.
		    BlPolygonGeometry exampleArrow } collect: [ :geometry |
			    extents collect: [ :extent | self cellFor: (self elementFor: geometry copy extent: extent) caption: extent printString ] ])
			   flatCollect: [ :each | each ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instancePolylineOpenVersusClosed [
	"Answer a demo of the same points as a polyline, an open path that is only stroked, and as a polygon,
	which closes the path from the last point back to the first one and is filled."

	<sampleInstance>
	| points |
	points := BlPolylineGeometry exampleZigZag vertices.
	^ self on: {
		  (self cellFor: (self elementFor: (BlPolylineGeometry vertices: points) extent: 100 @ 70) caption: 'polyline').
		  (self cellFor: (self elementFor: (BlPolygonGeometry vertices: points) extent: 100 @ 70) caption: 'polygon') }
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceRoundedPolygonRadius [
	"Answer a demo of the same triangle with its corners rounded with a radius of 0, 5 and 15."

	<sampleInstance>
	| points |
	points := BlRoundedPolygonGeometry exampleRoundedTriangle vertices.
	^ self on: (#( 0 5 15 ) collect: [ :radius |
		   self
			   cellFor: (self elementFor: (BlRoundedPolygonGeometry vertices: points radius: radius) extent: 100 @ 70)
			   caption: 'radius: ' , radius printString ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceRoundedRectangleCornerRadii [
	"Answer a demo of rounded rectangles: the same radius on all corners, a different radius on each corner,
	and a radius larger than the element, which is reduced so that the corners do not overlap."

	<sampleInstance>
	^ self on: {
		  (self cellFor: (self elementFor: (BlRoundedRectangleGeometry cornerRadius: 12) extent: 100 @ 70) caption: 'cornerRadius: 12').
		  (self
			   cellFor: (self
				    elementFor: (BlRoundedRectangleGeometry cornerRadii: (BlCornerRadii new
					      topLeft: 0;
					      topRight: 30;
					      bottomRight: 0;
					      bottomLeft: 10;
					      yourself))
				    extent: 100 @ 70)
			   caption: 'one radius per corner').
		  (self cellFor: (self elementFor: (BlRoundedRectangleGeometry cornerRadius: 100) extent: 100 @ 70) caption: 'cornerRadius: 100') }
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceSigmoidSharpnessAndBendingPoint [
	"Answer a demo of S-shaped curves between the same two points: the default one, a sharper one,
	one bending close to its start, and one forced to be vertical."

	<sampleInstance>
	^ self on: ({
		   ('default' -> BlSigmoidGeometry exampleSigmoid).
		   ('sharpness: 1' -> (BlSigmoidGeometry exampleSigmoid
			     sharpness: 1;
			     yourself)).
		   ('bendingPoint: 0.2' -> (BlSigmoidGeometry exampleSigmoid
			     bendingPoint: 0.2;
			     yourself)).
		   ('beVertical' -> (BlSigmoidGeometry exampleSigmoid
			     beVertical;
			     yourself)) } collect: [ :each | self cellFor: (self elementFor: each value extent: 100 @ 70) caption: each key ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceSquareVersusRectangle [
	"Answer a demo showing that in an element that is not square, a square is centered with the length of the
	smallest side, while a rectangle fills the whole element."

	<sampleInstance>
	^ self on: {
		  (self cellFor: (self elementFor: BlSquareGeometry new extent: 120 @ 60) caption: 'square in 120 x 60').
		  (self cellFor: (self elementFor: BlRectangleGeometry new extent: 120 @ 60) caption: 'rectangle in 120 x 60') }
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceStadiumExtents [
	"Answer a demo showing that a stadium is rounded on its shortest sides: horizontal when the element is wider,
	vertical when it is taller, and a circle when it is square."

	<sampleInstance>
	^ self on: ({
		   (120 @ 50).
		   (50 @ 100).
		   (70 @ 70) } collect: [ :extent |
			   self cellFor: (self elementFor: BlStadiumGeometry new extent: extent) caption: extent printString ])
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceSvgFillRules [
	"Answer a demo of the two fill rules on a path made of two nested squares drawn in the same direction:
	with the winding rule (the default) the inner square is filled,
	with the even-odd rule it is a hole."

	<sampleInstance>
	| path |
	path := 'M10,5 L90,5 L90,65 L10,65 Z M30,20 L70,20 L70,50 L30,50 Z'.
	^ self on: {
		  (self cellFor: (self elementFor: (BlSvgPath pathString: path) extent: 100 @ 70) caption: 'useWindingFillRule').
		  (self
			   cellFor: (self
				    elementFor: ((BlSvgPath pathString: path)
					     useEvenOddFillRule;
					     yourself)
				    extent: 100 @ 70)
			   caption: 'useEvenOddFillRule') }
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceSvgFilledAndStroked [
	"Answer a demo of the heart of `BlSvgPath exampleHeart` filled in black with no border, the default style of SVG given by `asElement`,
	then only stroked, then both filled and stroked. The path keeps its coordinates whatever the element extent."

	<sampleInstance>
	| heart |
	heart := BlSvgPath exampleHeart.
	^ self on: {
		  (self cellFor: (self elementFor: heart copy extent: 100 @ 70) caption: 'filled (SVG default)').
		  (self
			   cellFor: ((self elementFor: heart copy extent: 100 @ 70)
				    background: Color transparent;
				    border: (BlBorder paint: Color red width: 2);
				    yourself)
			   caption: 'stroked').
		  (self
			   cellFor: ((self elementFor: heart copy extent: 100 @ 70)
				    background: Color pink;
				    border: (BlBorder paint: Color red width: 2);
				    yourself)
			   caption: 'filled and stroked') }
]

{ #category : #instances }
BlElementGeometryDemo class >> instanceTriangleOrientations [
	"Answer a demo of the four orientations of a triangle: it points to the top, right (the default), bottom or left."

	<sampleInstance>
	^ self on: ({
		   (#beTop -> [ :triangle | triangle beTop ]).
		   (#beRight -> [ :triangle | triangle beRight ]).
		   (#beBottom -> [ :triangle | triangle beBottom ]).
		   (#beLeft -> [ :triangle | triangle beLeft ]) } collect: [ :each |
			   | triangle |
			   triangle := BlTriangleGeometry new.
			   each value value: triangle.
			   self cellFor: (self elementFor: triangle extent: 80 @ 60) caption: each key ])
]

{ #category : #'instance creation' }
BlElementGeometryDemo class >> on: aCollectionOfCells [
	"Answer a demo showing the cells in rows of at most four."

	^ self new
		  layout: (BlGridLayout horizontal
			   columnCount: (aCollectionOfCells size min: 4);
			   cellSpacing: 15;
			   yourself);
		  padding: (BlInsets all: 15);
		  background: Color white;
		  constraintsDo: [ :each |
			  each horizontal fitContent.
			  each vertical fitContent ];
		  addChildren: aCollectionOfCells;
		  yourself
]
