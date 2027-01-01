"
I define which edges of the children a `BlGridLayout` aligns: their bounds, or their bounds extended by their margins.
For this, I answer the margin that the grid must count on each side of a child.

## Variables

### Shared variables

- **ALIGN_BOUNDS** (`BlGridAlignBoundsMode`): shared instance answered by `alignBounds`.
- **ALIGN_MARGINS** (`BlGridAlignMarginsMode`): shared instance answered by `alignMargins`, the default mode of a grid.
"
Class {
	#name : #BlGridAlignmentMode,
	#superclass : #Object,
	#classVars : [
		'ALIGN_BOUNDS',
		'ALIGN_MARGINS'
	],
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #'alignment modes' }
BlGridAlignmentMode class >> alignBounds [
	^ ALIGN_BOUNDS
]

{ #category : #'alignment modes' }
BlGridAlignmentMode class >> alignMargins [
	^ ALIGN_MARGINS
]

{ #category : #'class initialization' }
BlGridAlignmentMode class >> initialize [
	
	ALIGN_MARGINS := BlGridAlignMarginsMode new.
	ALIGN_BOUNDS := BlGridAlignBoundsMode new
]

{ #category : #testing }
BlGridAlignmentMode class >> isAbstract [

	^ self == BlGridAlignmentMode
]

{ #category : #comparing }
BlGridAlignmentMode >> = anObject [
	self == anObject ifTrue: [ ^ true ].
	^ self class = anObject class
]

{ #category : #testing }
BlGridAlignmentMode >> isAlignBounds [
	^ false
]

{ #category : #testing }
BlGridAlignmentMode >> isAlignMargins [
	^ false
]

{ #category : #'computing margins' }
BlGridAlignmentMode >> marginOf: anChildElement in: aGridLayout isHorizontal: isHorizontal isLeading: isLeading [
	^ self subclassResponsibility
]
