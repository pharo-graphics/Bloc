"
I am the orientation of a `BlLinearLayout`: I translate the length (along the layout) and breadth (across it) used by the layout algorithm into the width and height of elements, extent specs and paddings.

I also place the children once they are measured: `BlLinearLayout>>layout:in:context:` delegates to my `layout:in:context:`.

## Examples

```
BlLinearLayout exampleWeightedRow
```

## Usage

1. `BlLinearLayout>>beHorizontal`, `beVertical` and `defaultOrientation` create an instance of one of my subclasses and give it to the layout with `orientation:`, which sets my `layout`.
2. `BlLinearLayoutMeasurer` and `BlLinearLayoutNode` ask me for lengths, breadths, specs and margins (`measuredLength:`, `lengthSpec:`, `marginBreadth:`…).
3. I belong to one layout; `inverted` answers the other orientation.
"
Class {
	#name : #BlLinearLayoutOrientation,
	#superclass : #Object,
	#instVars : [
		'layout'
	],
	#category : #'Bloc-Layout-Linear-Utilities'
}

{ #category : #factory }
BlLinearLayoutOrientation class >> horizontal [

	^ BlLinearLayoutHorizontalOrientation new
]

{ #category : #factory }
BlLinearLayoutOrientation class >> vertical [

	^ BlLinearLayoutVerticalOrientation new
]

{ #category : #comparing }
BlLinearLayoutOrientation >> = anObject [
	self == anObject
		ifTrue: [ ^ true ].
	^ self class = anObject class
]

{ #category : #orientation }
BlLinearLayoutOrientation >> breadthMode [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> breadthProperties: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> breadthSpec: anExtentSpec [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> extentBreadth: breadth lengthSpec: length [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> extentSpecBreadth: breadthSpec lengthSpec: lengthSpec [
	^ self subclassResponsibility
]

{ #category : #comparing }
BlLinearLayoutOrientation >> hash [
	^ self class hash
]

{ #category : #accessing }
BlLinearLayoutOrientation >> inverted [ 

	^ self subclassResponsibility 
]

{ #category : #testing }
BlLinearLayoutOrientation >> isHorizontal [
	^ false
]

{ #category : #testing }
BlLinearLayoutOrientation >> isVertical [
	^ false
]

{ #category : #accessing }
BlLinearLayoutOrientation >> layout [
	^ layout
]

{ #category : #accessing }
BlLinearLayoutOrientation >> layout: aLinearLayout [
	layout := aLinearLayout
]

{ #category : #layout }
BlLinearLayoutOrientation >> layout: anElement in: aRectangle context: aBlElementBoundsUpdateContext [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> lengthLinearProperties: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> lengthMode [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> lengthProperties: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> lengthSpec: anExtentSpec [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> marginBreadth: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> marginLength: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> measureChildWithMargin: child parentSpec: anExtentMeasurementSpec breadthUsed: breadthUsed lengthUsed: lengthUsed [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> measuredBreadth: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> measuredLength: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> minimalBreadth: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> minimalLength: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> paddingBreadth: anElement [
	^ self subclassResponsibility
]

{ #category : #orientation }
BlLinearLayoutOrientation >> paddingLength: anElement [
	^ self subclassResponsibility
]
