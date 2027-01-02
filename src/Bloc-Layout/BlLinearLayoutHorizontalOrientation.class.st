"
I am the orientation of a row: length is the width and breadth is the height. I place the children from left to right, or from right to left when the layout's direction is `rightToLeft`.

See `BlLinearLayoutOrientation` for my role.
"
Class {
	#name : #BlLinearLayoutHorizontalOrientation,
	#superclass : #BlLinearLayoutOrientation,
	#category : #'Bloc-Layout-Linear-Utilities'
}

{ #category : #printing }
BlLinearLayoutHorizontalOrientation >> axisName [

	^ 'horizontal'
]

{ #category : #alignment }
BlLinearLayoutHorizontalOrientation >> breadthAlignmentFor: aChild [

	^ self layout verticalAlignment alignmentForLinearChild: aChild
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> breadthMode [
	^ self layout cache heightMode
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> breadthProperties: anElement [
	^ anElement constraints vertical
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> breadthSpec: anExtentSpec [
	^ anExtentSpec heightSpec
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> extentBreadth: breadth lengthSpec: length [
	^ length @ breadth
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> extentSpecBreadth: breadthSpec lengthSpec: lengthSpec [

	^ BlExtentMeasurementSpec
		  widthSpec: lengthSpec
		  heightSpec: breadthSpec
]

{ #category : #accessing }
BlLinearLayoutHorizontalOrientation >> inverted [

	^ BlLinearLayoutVerticalOrientation new
]

{ #category : #testing }
BlLinearLayoutHorizontalOrientation >> isHorizontal [
	^ true
]

{ #category : #alignment }
BlLinearLayoutHorizontalOrientation >> lengthAlignment [

	^ self layout horizontalAlignment directed: self layout direction
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> lengthLinearProperties: aChildElement [
	^ aChildElement constraints linear horizontal
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> lengthMode [
	^ self layout cache widthMode
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> lengthProperties: aChildElement [
	^ aChildElement constraints horizontal
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> lengthSpec: anExtentSpec [
	^ anExtentSpec widthSpec
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> marginBreadth: anElement [

	^ anElement margin height
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> marginLength: anElement [

	^ anElement margin width
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> measureChildWithMargin: child parentSpec: anExtentMeasurementSpec breadthUsed: breadthUsed lengthUsed: lengthUsed [
	self layout
		measureChildWithMargins: child
		parentSpec: anExtentMeasurementSpec
		widthUsed: lengthUsed
		heightUsed: breadthUsed
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> measuredBreadth: anElement [
	^ anElement measuredHeight
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> measuredLength: anElement [
	^ anElement measuredWidth
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> minimalBreadth: anElement [
	^ anElement constraints minHeight
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> minimalLength: anElement [
	^ anElement constraints minWidth
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> paddingBreadth: anElement [

	^ anElement padding height
]

{ #category : #orientation }
BlLinearLayoutHorizontalOrientation >> paddingLength: anElement [

	^ anElement padding width
]

{ #category : #geometry }
BlLinearLayoutHorizontalOrientation >> pointAtLength: aLength breadth: aBreadth [

	^ aLength @ aBreadth
]
