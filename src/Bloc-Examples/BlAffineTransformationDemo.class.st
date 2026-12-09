"
I show what an affine transformation does to an element: a square drawn without any transformation next to the same square transformed by the `exampleTransformation` of a `BlAffineTransformation` subclass.

## Examples

```
BlAffineTransformationDemo exampleAllTransformations.
BlAffineTransformationDemo exampleRotation.
BlAffineTransformationDemo exampleRotationOrigins.
```

## Design Rationale

- I live in `Bloc-Examples` and not on the class side of `BlAffineTransformation`, so that the `Bloc` package does not depend on `Bloc-Text-Elements` (for the labels) nor on `Bloc-Layout`.
- I take the transformation class as an argument (`BlAffineTransformationDemo for: BlScalingTransformation`): sent an abstract class, I show one row per concrete subclass. Subclasses customize their row by overriding `exampleTransformation`, which stays in `Bloc`.
- I am a `BlElement` subclass: each demo is an instance of mine, the container of the rows.

## Usage

`BlAffineTransformationDemo for: aTransformationClass` answers a demo ready to be opened with `openInSpace`. Each demo is a new element, not meant to be reused.

## Implementation Notes

3D transformations cannot be drawn by the Alexandrie backend yet: their row shows a note instead of the transformed square.
"
Class {
	#name : #BlAffineTransformationDemo,
	#superclass : #BlElement,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #'private - demo' }
BlAffineTransformationDemo class >> classesFor: aTransformationClass [
	"Answer the transformation classes shown for aTransformationClass: itself when it is concrete, all its concrete subclasses otherwise."

	^ aTransformationClass isAbstract
		  ifTrue: [ aTransformationClass allSubclasses reject: [ :each | each isAbstract ] ]
		  ifFalse: [ { aTransformationClass } ]
]

{ #category : #examples }
BlAffineTransformationDemo class >> exampleAllTransformations [
	"Open a demo with one row per concrete affine transformation class."

	<example>
	^ self instanceAllTransformations openInSpace
]

{ #category : #examples }
BlAffineTransformationDemo class >> exampleRotation [
	"Open a demo of the rotation transformation only."

	<example>
	^ self instanceRotation openInSpace
]

{ #category : #examples }
BlAffineTransformationDemo class >> exampleRotationOrigins [
	"Open a demo of the same rotation applied with three different origins."

	<example>
	^ self instanceRotationOrigins openInSpace
]

{ #category : #'instance creation' }
BlAffineTransformationDemo class >> for: aTransformationClass [
	"Answer a demo showing a square without any transformation next to the same square transformed by the #exampleTransformation of aTransformationClass.
	For an abstract class, show one row per concrete subclass."

	| container |
	container := self newWithLayout: (BlLinearLayout vertical interspace: 40).
	(self classesFor: aTransformationClass) do: [ :each | container addChild: (self rowFor: each) ].
	^ container
]

{ #category : #'private - demo' }
BlAffineTransformationDemo class >> frameAround: aSquare [
	"Answer a gray frame showing where aSquare is without transformation, containing aSquare.
	The frame does not clip, so a transformed square stays visible."

	^ BlElement new
		  extent: 60 @ 60;
		  border: (BlBorder paint: Color gray width: 1);
		  clipChildren: false;
		  addChild: aSquare;
		  yourself
]

{ #category : #instances }
BlAffineTransformationDemo class >> instanceAllTransformations [
	"Answer a demo with one row per concrete affine transformation class."

	<sampleInstance>
	^ self for: BlAffineTransformation
]

{ #category : #instances }
BlAffineTransformationDemo class >> instanceRotation [
	"Answer a demo of the rotation transformation only."

	<sampleInstance>
	^ self for: BlRotationTransformation
]

{ #category : #instances }
BlAffineTransformationDemo class >> instanceRotationOrigins [
	"Answer a demo of the same 30 degree rotation applied with three different origins: center (the default), top-left and right-center.
	The first square is the reference: it is displayed without any transformation.
	Each gray frame shows where the square would be without the transformation."

	<sampleInstance>
	| container |
	container := self newWithLayout: (BlLinearLayout horizontal interspace: 40).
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

{ #category : #'instance creation' }
BlAffineTransformationDemo class >> newWithLayout: aLayout [
	"Answer an empty demo container laid out by aLayout, fitting its content."

	^ self new
		  layout: aLayout;
		  padding: (BlInsets all: 40);
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  yourself
]

{ #category : #'private - demo' }
BlAffineTransformationDemo class >> rowFor: aTransformationClass [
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
BlAffineTransformationDemo class >> square [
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
BlAffineTransformationDemo class >> squareTransformedBy: anAffineTransformation [
	"Answer the square transformed by anAffineTransformation, in a frame showing where it is without the transformation."

	^ self frameAround: (self square
		   transformation: (BlElementLocalTransformation newWith: anAffineTransformation);
		   yourself)
]

{ #category : #'private - demo' }
BlAffineTransformationDemo class >> untransformedSquare [
	"Answer the reference square, without any transformation, in its frame."

	^ self frameAround: self square
]
