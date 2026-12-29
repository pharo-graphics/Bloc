"
I show `BlImageElement`: its fits, the extent it takes, and what its geometry, its border and its padding do to its image.

## Examples

```
BlImageElementDemo exampleShowAll.
```

```
| demo |
demo := BlImageElementDemo new.
demo show: demo fits.
```
"
Class {
	#name : #BlImageElementDemo,
	#superclass : #BlBlocDemo,
	#category : #'Bloc-Examples-Demo'
}

{ #category : #'private - demo' }
BlImageElementDemo >> cellFor: anElement caption: aString [
	"Answer anElement above aString. All the cells have the same minimal width, so that the ones of two rows are aligned."

	^ BlElement new
		  layout: (BlLinearLayout vertical interspace: 6);
		  constraintsDo: [ :constraints |
			  constraints minWidth: 140.
			  constraints horizontal fitContent.
			  constraints vertical fitContent ];
		  addChildren: {
			  anElement.
			  (BlTextElement new text: aString asRopedText) };
		  yourself
]

{ #category : #accessing }
BlImageElementDemo >> demoSelectors [

	^ #( #fits #extents #geometryAndBorder )
]

{ #category : #demos }
BlImageElementDemo >> extents [
	"Answer a demo of the extent of the element, which follows its image when a width or a height is missing."

	^ self rowOf: {
		  (self cellFor: self newImageElement caption: 'own extent').
		  (self cellFor: (self newImageElement width: 150) caption: 'width: 150').
		  (self cellFor: (self newImageElement height: 30) caption: 'height: 30').
		  (self cellFor: (self newImageElement maxExtent: 60 @ 60) caption: 'maxExtent: 60 @ 60') }
]

{ #category : #demos }
BlImageElementDemo >> fits [
	"Answer a demo of each fit for the same image of 100 x 50 pixels, in larger elements (top) and in smaller ones (bottom)."

	^ BlElement new
		  layout: BlLinearLayout vertical;
		  constraintsDo: [ :constraints |
			  constraints horizontal fitContent.
			  constraints vertical fitContent ];
		  addChildren: {
			  (self rowOfFitsIn: 140 @ 140).
			  (self rowOfFitsIn: 80 @ 80) };
		  yourself
]

{ #category : #demos }
BlImageElementDemo >> geometryAndBorder [
	"Answer a demo of an image clipped by the geometry of its element, under its border (left and middle), and inside its padding (right)."

	^ self rowOf: {
		  (self
			   cellFor: (self newImageElement
				    fit: BlImageFit cover;
				    extent: 100 @ 100;
				    geometry: BlCircleGeometry new;
				    border: (BlBorder paint: Color orange width: 4))
			   caption: 'circle').
		  (self
			   cellFor: (self newImageElement
				    fit: BlImageFit cover;
				    extent: 100 @ 100;
				    geometry: (BlRoundedRectangleGeometry cornerRadius: 20))
			   caption: 'rounded rectangle').
		  (self
			   cellFor: (self newImageElement
				    extent: 100 @ 100;
				    padding: (BlInsets all: 10);
				    background: Color veryVeryLightGray)
			   caption: 'padding and background') }
]

{ #category : #'private - demo' }
BlImageElementDemo >> newImageElement [

	^ BlImageElement new
		  image: BlImageBackground exampleImage image;
		  border: (BlBorder paint: Color gray width: 1);
		  yourself
]

{ #category : #'private - demo' }
BlImageElementDemo >> rowOf: aCollectionOfCells [
	"Answer an element showing the cells side by side."

	^ BlElement new
		  layout: (BlLinearLayout horizontal interspace: 30);
		  padding: (BlInsets all: 30);
		  background: Color white;
		  constraintsDo: [ :constraints |
			  constraints horizontal fitContent.
			  constraints vertical fitContent ];
		  addChildren: aCollectionOfCells;
		  yourself
]

{ #category : #'private - demo' }
BlImageElementDemo >> rowOfFitsIn: aPoint [
	"Answer a row showing each fit in an element whose extent is aPoint."

	^ self rowOf: ({
		   (BlImageFit contain -> 'BlImageFit contain').
		   (BlImageFit cover -> 'BlImageFit cover').
		   (BlImageFit fill -> 'BlImageFit fill').
		   (BlImageFit none -> 'BlImageFit none').
		   (BlImageFit scaleDown -> 'BlImageFit scaleDown') } collect: [ :association |
			   self
				   cellFor: (self newImageElement
					    fit: association key;
					    extent: aPoint)
				   caption: association value ])
]
