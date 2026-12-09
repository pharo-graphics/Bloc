"
I show the backgrounds of Bloc (`BlBackground` and its subclasses): each demo is a row of cells, an element with a background above a caption and the class of its background.

## Examples

```
BlBackgroundDemo exampleBackgroundKinds.
BlBackgroundDemo exampleImagePlacement.
BlBackgroundDemo exampleFormSetPlacement.
```

## Design Rationale

- I live in `Bloc-Examples` and not on the class side of `BlBackground`, so that `Bloc` does not depend on `Bloc-Text-Elements` nor `Bloc-Layout`.
- The `example…` methods of the background classes and their helpers (`BlAbstractImageBackground class>>demoFormAtScale:`) stay in `Bloc`: they bring no dependency.
- I am a `BlElement` subclass: each demo is an instance of mine, the row of cells, created by `on:`.

## Usage

`BlBackgroundDemo on: aCollectionOfCells` answers a demo showing the cells side by side; the `instance…` methods build it and the `example…` methods open it in a space. Each demo is a new element, not meant to be reused.

## Implementation Notes

Composite backgrounds are not shown: they currently draw only their last background.
"
Class {
	#name : #BlBackgroundDemo,
	#superclass : #BlElement,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #'private - demo' }
BlBackgroundDemo class >> cellFor: anElement caption: aString [
	"Answer anElement in a gray frame, above aString and the class of its background."

	| frame |
	frame := BlElement new
		         layout: BlFrameLayout new;
		         border: (BlBorder paint: Color gray width: 1);
		         constraintsDo: [ :c |
			         c horizontal fitContent.
			         c vertical fitContent ];
		         yourself.
	frame addChild: anElement.
	^ BlElement new
		  layout: (BlLinearLayout vertical interspace: 6);
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  addChildren: {
			  frame.
			  (BlTextElement new text: aString asRopedText).
			  (BlTextElement new text: anElement background class name asRopedText) };
		  yourself
]

{ #category : #examples }
BlBackgroundDemo class >> exampleBackgroundKinds [
	"Open a demo of the main kinds of backgrounds."

	<example>
	^ self instanceBackgroundKinds openInSpace
]

{ #category : #examples }
BlBackgroundDemo class >> exampleFormSetPlacement [
	"Open a demo of how a form set background is drawn."

	<example>
	^ self instanceFormSetPlacement openInSpace
]

{ #category : #examples }
BlBackgroundDemo class >> exampleImagePlacement [
	"Open a demo of how an image background is drawn."

	<example>
	^ self instanceImagePlacement openInSpace
]

{ #category : #instances }
BlBackgroundDemo class >> instanceBackgroundKinds [
	"Answer a demo of the main kinds of backgrounds, each created the simplest way and given to an element.
	The caption says what was given to #background:; below it is the class of the resulting background.
	Composite backgrounds are not shown: they currently draw only their last background."

	<sampleInstance>
	^ self on: {
		  (self
			   cellFor: (BlElement new
				    extent: 120 @ 60;
				    background: Color blue;
				    yourself)
			   caption: 'Color blue').
		  (self
			   cellFor: (BlElement new
				    extent: 120 @ 60;
				    background: (BlBackground paint: (BlLinearGradientPaint horizontal
					      stops: {
						      (0 -> Color blue).
						      (1 -> Color red) };
					      yourself));
				    yourself)
			   caption: 'a gradient paint').
		  (self
			   cellFor: (BlElement new
				    extent: 120 @ 60;
				    background: BlImageBackground exampleImage image;
				    yourself)
			   caption: 'a Form').
		  (self
			   cellFor: (BlElement new
				    extent: 120 @ 60;
				    background: BlBackground transparent;
				    yourself)
			   caption: 'BlBackground transparent') }
]

{ #category : #instances }
BlBackgroundDemo class >> instanceFormSetPlacement [
	"Answer a demo of how a form set background is drawn: like an image background, at its own size from the top-left corner (left),
	clipped by the geometry of the element (middle), and with an opacity (right).
	On a display with a scale of 2, the 200 x 100 form of the set is used, so the logo stays sharp."

	<sampleInstance>
	| formSet |
	formSet := BlFormSetBackground exampleFormSet formSet.
	^ self on: {
		  (self
			   cellFor: (BlElement new
				    extent: 130 @ 70;
				    background: (BlFormSetBackground formSet: formSet);
				    yourself)
			   caption: 'own size, top-left').
		  (self
			   cellFor: (BlElement new
				    extent: 70 @ 70;
				    geometry: BlCircleGeometry new;
				    background: (BlFormSetBackground formSet: formSet);
				    yourself)
			   caption: 'clipped by geometry').
		  (self
			   cellFor: (BlElement new
				    extent: 130 @ 70;
				    background: ((BlFormSetBackground formSet: formSet) opacity: 0.4);
				    yourself)
			   caption: 'opacity: 0.4') }
]

{ #category : #instances }
BlBackgroundDemo class >> instanceImagePlacement [
	"Answer a demo of how an image background is drawn: at its own size from the top-left corner (left),
	clipped by the geometry of the element (middle), and with an opacity (right)."

	<sampleInstance>
	| image |
	image := BlImageBackground exampleImage image.
	^ self on: {
		  (self
			   cellFor: (BlElement new
				    extent: 130 @ 70;
				    background: (BlImageBackground image: image);
				    yourself)
			   caption: 'own size, top-left').
		  (self
			   cellFor: (BlElement new
				    extent: 70 @ 70;
				    geometry: BlCircleGeometry new;
				    background: (BlImageBackground image: image);
				    yourself)
			   caption: 'clipped by geometry').
		  (self
			   cellFor: (BlElement new
				    extent: 130 @ 70;
				    background: ((BlImageBackground image: image) opacity: 0.4);
				    yourself)
			   caption: 'opacity: 0.4') }
]

{ #category : #'instance creation' }
BlBackgroundDemo class >> on: aCollectionOfCells [
	"Answer a demo showing the cells side by side."

	^ self new
		  layout: (BlLinearLayout horizontal interspace: 30);
		  padding: (BlInsets all: 30);
		  background: Color white;
		  constraintsDo: [ :c |
			  c horizontal fitContent.
			  c vertical fitContent ];
		  addChildren: aCollectionOfCells;
		  yourself
]
