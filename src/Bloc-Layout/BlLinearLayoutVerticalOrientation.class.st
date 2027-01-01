"
I am the orientation of a column: length is the height and breadth is the width. I place the children from top to bottom; when the layout's direction is `rightToLeft`, I reverse their order and align them on the right.

See `BlLinearLayoutOrientation` for my role.
"
Class {
	#name : #BlLinearLayoutVerticalOrientation,
	#superclass : #BlLinearLayoutOrientation,
	#category : #'Bloc-Layout-Linear-Utilities'
}

{ #category : #printing }
BlLinearLayoutVerticalOrientation >> axisName [

	^ 'vertical'
]

{ #category : #alignment }
BlLinearLayoutVerticalOrientation >> breadthAlignmentFor: aChild [

	^ (self layout horizontalAlignment alignmentForLinearChild: aChild) directed: self layout direction
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> breadthMode [
	^ self layout cache widthMode
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> breadthProperties: anElement [
	^ anElement constraints horizontal
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> breadthSpec: anExtentSpec [
	^ anExtentSpec widthSpec
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> extentBreadth: breadth lengthSpec: length [
	^ breadth @ length
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> extentSpecBreadth: breadthSpec lengthSpec: lengthSpec [

	^ BlExtentMeasurementSpec
		  widthSpec: breadthSpec
		  heightSpec: lengthSpec
]

{ #category : #accessing }
BlLinearLayoutVerticalOrientation >> inverted [

	^ BlLinearLayoutHorizontalOrientation new
]

{ #category : #testing }
BlLinearLayoutVerticalOrientation >> isVertical [
	^ true
]

{ #category : #alignment }
BlLinearLayoutVerticalOrientation >> lengthAlignment [

	^ self layout verticalAlignment directed: self layout direction
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> lengthLinearProperties: aChildElement [
	^ aChildElement constraints linear vertical
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> lengthMode [
	^ self layout cache heightMode
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> lengthProperties: aChildElement [
	^ aChildElement constraints vertical
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> lengthSpec: anExtentSpec [
	^ anExtentSpec heightSpec
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> marginBreadth: anElement [

	^ anElement margin width
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> marginLength: anElement [

	^ anElement margin height
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> measureChildWithMargin: child parentSpec: anExtentMeasurementSpec breadthUsed: breadthUsed lengthUsed: lengthUsed [
	self layout
		measureChildWithMargins: child
		parentSpec: anExtentMeasurementSpec
		widthUsed: breadthUsed
		heightUsed: lengthUsed
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> measuredBreadth: anElement [
	^ anElement measuredWidth
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> measuredLength: anElement [
	^ anElement measuredHeight
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> minimalBreadth: anElement [
	^ anElement constraints minWidth
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> minimalLength: anElement [
	^ anElement constraints minHeight
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> paddingBreadth: anElement [

	^ anElement padding width
]

{ #category : #orientation }
BlLinearLayoutVerticalOrientation >> paddingLength: anElement [

	^ anElement padding height
]

{ #category : #geometry }
BlLinearLayoutVerticalOrientation >> pointAtLength: aLength breadth: aBreadth [

	^ aBreadth @ aLength
]
