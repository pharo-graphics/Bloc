"
I place the children one after the other along my orientation, and I start a new line when there is no more space.
I delegate the computation to my measurer. Children can be configured with `BlFlowLayoutConstraints`.

## Variables

### Instance variables

- **measurer** (`BlFlowLayoutMeasurer`): computes the sizes and the positions of the children; it follows my orientation.
- **orientation** (`BlLayoutOrientation`): direction of the lines, horizontal by default.
- **horizontalAlignment** (`BlElementAlignment`): alignment of the children on the horizontal axis, start by default.
- **verticalAlignment** (`BlElementAlignment`): alignment of the children on the vertical axis, start by default.
"
Class {
	#name : #BlFlowLayout,
	#superclass : #BlLayout,
	#traits : 'TBlAlignable + TBlOrientableLayout',
	#classTraits : 'TBlAlignable classTrait + TBlOrientableLayout classTrait',
	#instVars : [
		'measurer',
		'orientation',
		'horizontalAlignment',
		'verticalAlignment'
	],
	#category : #'Bloc-Layout-Flow'
}

{ #category : #constraints }
BlFlowLayout class >> constraints [
	^ BlFlowLayoutConstraints new
]

{ #category : #factory }
BlFlowLayout class >> horizontal [
	^ self new
		horizontal;
		yourself
]

{ #category : #factory }
BlFlowLayout class >> vertical [
	^ self new
		vertical;
		yourself
]

{ #category : #accessing }
BlFlowLayout >> alignment [
	^ self horizontalAlignment + self verticalAlignment
]

{ #category : #accessing }
BlFlowLayout >> beHorizontal [

	orientation := BlLayoutOrientation horizontal.
	measurer beHorizontal
]

{ #category : #accessing }
BlFlowLayout >> beVertical [

	orientation := BlLayoutOrientation vertical.
	measurer beVertical
]

{ #category : #initialization }
BlFlowLayout >> defaultHorizontalAlignment [
	"By default alignment should not influence on layout process,
	so to not deal with nils use null object"
	<return: #BlNullAlignment>
	
	^ BlElementAlignment start horizontal
]

{ #category : #initialization }
BlFlowLayout >> defaultOrientation [
	^ BlLayoutOrientation horizontal
]

{ #category : #initialization }
BlFlowLayout >> defaultVerticalAlignment [
	"By default alignment should not influence on layout process,
	so to not deal with nils use null object"
	<return: #BlNullAlignment>
	
	^ BlElementAlignment start vertical
]

{ #category : #accessing }
BlFlowLayout >> horizontal [

	self beHorizontal
]

{ #category : #accessing }
BlFlowLayout >> horizontalAlignment [
	^ horizontalAlignment
]

{ #category : #accessing }
BlFlowLayout >> horizontalAlignment: anAlignment [
	horizontalAlignment := anAlignment
]

{ #category : #initialization }
BlFlowLayout >> initialize [
	super initialize.
	
	verticalAlignment := self defaultVerticalAlignment.
	horizontalAlignment := self defaultHorizontalAlignment.
	measurer := self newMeasurer.
	self orientation: self defaultOrientation
]

{ #category : #layout }
BlFlowLayout >> layout: anElement in: newBounds context: aBlElementBoundsUpdateContext [
	measurer layout: anElement in: newBounds context: aBlElementBoundsUpdateContext.
	self layoutIgnored: anElement context: aBlElementBoundsUpdateContext
]

{ #category : #measure }
BlFlowLayout >> measure: anElement with: anExtentSpec [

	| extentSpec |
	extentSpec := anExtentSpec limitedTo: anElement maxExtent.
	measurer measure: anElement with: extentSpec.
	self measureIgnored: anElement with: extentSpec
]

{ #category : #initialization }
BlFlowLayout >> newMeasurer [

	^ BlFlowLayoutMeasurer for: self
]

{ #category : #accessing }
BlFlowLayout >> orientation [
	^ orientation
]

{ #category : #accessing }
BlFlowLayout >> orientation: aLayoutOrientation [
	"Dispatches to self horizontal or vertical"
	aLayoutOrientation of: self
]

{ #category : #accessing }
BlFlowLayout >> vertical [

	self beVertical
]

{ #category : #accessing }
BlFlowLayout >> verticalAlignment [
	^ verticalAlignment
]

{ #category : #accessing }
BlFlowLayout >> verticalAlignment: anAlignment [
	verticalAlignment := anAlignment
]
