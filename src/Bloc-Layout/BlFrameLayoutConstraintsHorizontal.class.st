"
I place a child horizontally in a `BlFrameLayout`: aligned on a side or on the center of the parent, or on a coordinate relative to the width of the parent (`alignLeftAt:`, `alignCenterAt:`, `alignRightAt:`).

## Variables

### Instance variables

- **alignment** (`BlElementAlignment`): horizontal alignment of the child, left by default.
- **weight** (`Number`): part of the parent width taken by a child that matches its parent, 1.0 by default.
"
Class {
	#name : #BlFrameLayoutConstraintsHorizontal,
	#superclass : #BlLayoutConstraintsAxis,
	#instVars : [
		'alignment',
		'weight'
	],
	#category : #'Bloc-Layout-Frame'
}

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignCenter [
	"I align the center of the child element horizontally with the center of the parent"

	alignment := BlElementAlignment horizontal center
]

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignCenterAt: aUnitCoordinateNumber [
	"Align the center of the element horizontally with a unit-coordinate inside of the parent"

	alignment := BlHorizontalCoordinateStartAlignment new
		coordinate: aUnitCoordinateNumber;
		relativeAlignment: BlElementAlignment horizontal center
]

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignLeft [
	alignment := BlElementAlignment horizontal start
]

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignLeftAt: aUnitCoordinateNumber [
	"Align the left of the element horizontally with a unit-coordinate inside of the parent"

	alignment := BlHorizontalCoordinateLeftAlignment new
		             coordinate: aUnitCoordinateNumber;
		             relativeAlignment: BlElementAlignment horizontal start
]

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignNone [
	alignment := BlElementAlignment horizontal null
]

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignRight [
	alignment := BlElementAlignment horizontal end
]

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignRightAt: aUnitCoordinateNumber [
	"Align the right of the element horizontally with a unit-coordinate inside of the parent"

	alignment := BlHorizontalCoordinateRightAlignment new
		coordinate: aUnitCoordinateNumber;
		relativeAlignment: BlElementAlignment horizontal end
]

{ #category : #accessing }
BlFrameLayoutConstraintsHorizontal >> alignment [
	^ alignment
]

{ #category : #alignment }
BlFrameLayoutConstraintsHorizontal >> alignment: aBlElementAlignment [
	alignment := aBlElementAlignment
]

{ #category : #initialization }
BlFrameLayoutConstraintsHorizontal >> initialize [
	super initialize.
	
	alignment := BlElementAlignment horizontal start.
	weight := 1.0
]

{ #category : #accessing }
BlFrameLayoutConstraintsHorizontal >> weight [
	<return: #Number>

	^ weight
]

{ #category : #accessing }
BlFrameLayoutConstraintsHorizontal >> weight: aNumber [
	"If the weight is zero, a child will have zero size along the corresponding axis"
	self
		assert: [ aNumber isNotNil ]
		description: [ 'Weight can not be nil' ].
	self
		assert: [ aNumber >= 0 ]
		description: [ 'Weight can not be negative' ].

	weight := aNumber
]
