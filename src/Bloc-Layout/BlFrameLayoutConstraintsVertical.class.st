"
I place a child vertically in a `BlFrameLayout`: aligned on a side or on the center of the parent, or on a coordinate relative to the height of the parent (`alignTopAt:`, `alignCenterAt:`, `alignBottomAt:`).

## Variables

### Instance variables

- **alignment** (`BlElementAlignment`): vertical alignment of the child, top by default.
- **weight** (`Number`): part of the parent height taken by a child that matches its parent, 1.0 by default.
"
Class {
	#name : #BlFrameLayoutConstraintsVertical,
	#superclass : #BlLayoutConstraintsAxis,
	#instVars : [
		'alignment',
		'weight'
	],
	#category : #'Bloc-Layout-Frame'
}

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignBottom [
	alignment := BlElementAlignment vertical end
]

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignBottomAt: aUnitCoordinateNumber [
	"Align the bottom of the element vertically with a unit-coordinate inside of the parent"

	alignment := BlVerticalCoordinateBottomAlignment new
		coordinate: aUnitCoordinateNumber;
		relativeAlignment: BlElementAlignment vertical end
]

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignCenter [
	"I align the center of the child element vertically with the center of the parent"

	alignment := BlElementAlignment vertical center
]

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignCenterAt: aUnitCoordinateNumber [
	"Align the center of the element vertically with a unit-coordinate inside of the parent"

	alignment := BlVerticalCoordinateTopAlignment new
		coordinate: aUnitCoordinateNumber;
		relativeAlignment: BlElementAlignment vertical center
]

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignNone [
	alignment := BlElementAlignment vertical null
]

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignTop [
	alignment := BlElementAlignment vertical start
]

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignTopAt: aUnitCoordinateNumber [
	"Align the top of the element vertically with a unit-coordinate inside of the parent"

	alignment := BlVerticalCoordinateTopAlignment new
		coordinate: aUnitCoordinateNumber;
		relativeAlignment: BlElementAlignment vertical start
]

{ #category : #accessing }
BlFrameLayoutConstraintsVertical >> alignment [
	^ alignment
]

{ #category : #alignment }
BlFrameLayoutConstraintsVertical >> alignment: aBlElementAlignment [
	alignment := aBlElementAlignment
]

{ #category : #initialization }
BlFrameLayoutConstraintsVertical >> initialize [
	super initialize.

	alignment := BlElementAlignment vertical start.
	weight := 1.0
]

{ #category : #accessing }
BlFrameLayoutConstraintsVertical >> weight [
	<return: #Number>

	^ weight
]

{ #category : #accessing }
BlFrameLayoutConstraintsVertical >> weight: aNumber [
	self
		assert: [ aNumber isNotNil ]
		description: [ 'Weight can not be nil' ].
	self
		assert: [ aNumber >= 0 ]
		description: [ 'Weight can not be negative' ].

	weight := aNumber
]
