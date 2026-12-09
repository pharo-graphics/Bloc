"
I show what an affine transformation does to an element: a square drawn without any transformation next to the same square transformed by the `exampleTransformation` of a `BlAffineTransformation` subclass.

## Examples

```
BlAffineTransformationDemo exampleShowAll.
```

```
| demo |
demo := BlAffineTransformationDemo new.
demo show: (demo transformationsOf: BlScalingTransformation).
```

## Design Rationale

- `transformationsOf:` takes the transformation class as an argument: sent an abstract class, it shows one row per concrete subclass. Subclasses customize their row by overriding `exampleTransformation`, which stays in `Bloc`. It takes an argument, so it is not listed in `demoSelectors`.

## Implementation Notes

3D transformations cannot be drawn by the Alexandrie backend yet: their row shows a note instead of the transformed square.
"
Class {
	#name : #BlAffineTransformationDemo,
	#superclass : #BlBlocDemo,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #demos }
BlAffineTransformationDemo >> allTransformations [
	"Answer a demo with one row per concrete affine transformation class."

	^ self transformationsOf: BlAffineTransformation
]

{ #category : #'private - demo' }
BlAffineTransformationDemo >> classesFor: aTransformationClass [
	"Answer the transformation classes shown for aTransformationClass: itself when it is concrete, all its concrete subclasses otherwise."

	^ aTransformationClass isAbstract
		  ifTrue: [ aTransformationClass allSubclasses reject: [ :each | each isAbstract ] ]
		  ifFalse: [ { aTransformationClass } ]
]

{ #category : #'private - demo' }
BlAffineTransformationDemo >> containerWithLayout: aLayout [
	"Answer an empty demo container laid out by aLayout, fitting its content."

	^ BlElement new
		  layout: aLayout;
		  padding: (BlInsets all: 40);
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  yourself
]

{ #category : #accessing }
BlAffineTransformationDemo >> demoSelectors [

	^ #( #allTransformations #rotation #rotationOrigins )
]

{ #category : #'private - demo' }
BlAffineTransformationDemo >> frameAround: aSquare [
	"Answer a gray frame showing where aSquare is without transformation, containing aSquare.
	The frame does not clip, so a transformed square stays visible."

	^ BlElement new
		  extent: 60 @ 60;
		  border: (BlBorder paint: Color gray width: 1);
		  clipChildren: false;
		  addChild: aSquare;
		  yourself
]

{ #category : #demos }
BlAffineTransformationDemo >> rotation [
	"Answer a demo of the rotation transformation only."

	^ self transformationsOf: BlRotationTransformation
]

{ #category : #demos }
BlAffineTransformationDemo >> rotationOrigins [
	"Answer a demo of the same 30 degree rotation applied with three different origins: center (the default), top-left and right-center.
	The first square is the reference: it is displayed without any transformation.
	Each gray frame shows where the square would be without the transformation."

	| container |
	container := self containerWithLayout: (BlLinearLayout horizontal interspace: 40).
	container addChild: self untransformedSquare.
	{
		BlAffineTransformationCenterOrigin defaultInstance.
		BlAffineTransformationTopLeftOrigin new.
		BlAffineTransformationRightCenterOrigin new } do: [ :anOrigin |
			container addChild: (self squareTransformedBy: (BlRotationTransformation new
				  angle: 30;
				  axis: BlVector zAxis;
				  origin: anOrigin;
				  yourself)) ].
	^ container
]

{ #category : #'private - demo' }
BlAffineTransformationDemo >> rowFor: aTransformationClass [
	"Answer an element showing the name of aTransformationClass, the reference square without any transformation, and the same square transformed by its #exampleTransformation.
	3D transformations cannot be drawn by the Alexandrie backend yet, so a note is shown instead of the transformed square."

	| transformation row |
	transformation := aTransformationClass exampleTransformation.
	row := BlElement new
		       layout: (BlLinearLayout horizontal interspace: 40);
		       constraintsDo: [ :c |
			       c horizontal fitContent.
			       c vertical fitContent ];
		       clipChildren: false;
		       addChild: (BlTextElement new
			        text: aTransformationClass name asRopedText;
			        constraintsDo: [ :c | c horizontal exact: 260 ];
			        yourself);
		       addChild: self untransformedSquare;
		       yourself.
	row addChild: (transformation is2D
		 ifTrue: [ self squareTransformedBy: transformation ]
		 ifFalse: [
			 BlTextElement new
				 text: '3D transformation: not drawable yet' asRopedText;
				 yourself ]).
	^ row
]

{ #category : #'private - demo' }
BlAffineTransformationDemo >> square [
	"Answer a translucent blue square with a red marker in its top-left corner, which makes reflections and rotations visible."

	^ BlElement new
		  extent: 60 @ 60;
		  background: (Color blue alpha: 0.4);
		  addChild: (BlElement new
			   extent: 15 @ 15;
			   background: Color red;
			   yourself);
		  yourself
]

{ #category : #'private - demo' }
BlAffineTransformationDemo >> squareTransformedBy: anAffineTransformation [
	"Answer the square transformed by anAffineTransformation, in a frame showing where it is without the transformation."

	^ self frameAround: (self square
		   transformation: (BlElementLocalTransformation newWith: anAffineTransformation);
		   yourself)
]

{ #category : #demos }
BlAffineTransformationDemo >> transformationsOf: aTransformationClass [
	"Answer a demo showing a square without any transformation next to the same square transformed by the #exampleTransformation of aTransformationClass.
	For an abstract class, show one row per concrete subclass."

	^ (self containerWithLayout: (BlLinearLayout vertical interspace: 40))
		  addChildren: ((self classesFor: aTransformationClass) collect: [ :each | self rowFor: each ]);
		  yourself
]

{ #category : #'private - demo' }
BlAffineTransformationDemo >> untransformedSquare [
	"Answer the reference square, without any transformation, in its frame."

	^ self frameAround: self square
]
