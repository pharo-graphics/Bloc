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

{ #category : #testing }
BlLinearLayoutOrientation class >> isAbstract [

	^ self == BlLinearLayoutOrientation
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

{ #category : #printing }
BlLinearLayoutOrientation >> axisName [
	"Answer the name of my axis, as shown in the print string of the layout"

	^ self subclassResponsibility
]

{ #category : #alignment }
BlLinearLayoutOrientation >> breadthAlignmentFor: aChild [
	"Answer the alignment of aChild across my length: the alignment of the layout when it has one on that axis, otherwise the alignment of aChild"

	^ self subclassResponsibility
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
	"Place the children of anElement one after the other along my length, from their previously measured extent"

	| children length breadth groupBounds innerBounds turn |
	children := anElement children accountedByLayout.

	"The spacings are part of the group of children that is aligned"
	length := self layout cellSpacing * (children size + 1) + ((self layout interspace max: 0.0) * (children size - 1 max: 0)).
	breadth := 0.0.
	self layout direction with: children do: [ :child |
		length := length + (self measuredLength: child) + ((self marginLength: child) max: 0.0).
		breadth := breadth max: (self measuredBreadth: child) + ((self marginBreadth: child) max: 0.0) ].

	innerBounds := anElement padding inset: anElement boundsInLocal.
	groupBounds := anElement padding topLeft extent: (self pointAtLength: length breadth: breadth).
	groupBounds = innerBounds ifFalse: [ groupBounds := groupBounds translateBy: (self lengthAlignment translationOf: groupBounds in: innerBounds) ].

	turn := 1.
	self layout direction with: children inject: groupBounds origin into: [ :origin :child |
		| childBounds childMarginBounds |
		childBounds := origin + (child margin topLeft max: 0.0 @ 0.0) extent: child measuredExtent.
		childMarginBounds := origin extent: child measuredExtent + (child margin extent max: 0.0 @ 0.0).
		"The alignment reads only the extent of innerBounds across my length"
		childBounds := childBounds translateBy: ((self breadthAlignmentFor: child) translationOf: childMarginBounds in: innerBounds).
		childBounds := childBounds translateBy: (self pointAtLength: self layout cellSpacing + (turn - 1 * (self layout interspace max: 0.0)) breadth: 0.0).
		child applyLayoutIn: childBounds context: aBlElementBoundsUpdateContext.
		turn := turn + 1.
		origin + (self pointAtLength: (self measuredLength: child) + ((self marginLength: child) max: 0.0) + self layout cellSpacing breadth: 0.0) ]
]

{ #category : #alignment }
BlLinearLayoutOrientation >> lengthAlignment [
	"Answer the alignment of the layout along my length: it aligns the group of children in the parent"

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

{ #category : #geometry }
BlLinearLayoutOrientation >> pointAtLength: aLength breadth: aBreadth [
	"Answer the point whose coordinate along my length is aLength and across it aBreadth"

	^ self subclassResponsibility
]
