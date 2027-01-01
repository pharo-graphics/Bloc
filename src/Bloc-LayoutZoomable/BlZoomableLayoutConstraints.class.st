"
I hold the scale that a `BlZoomableLayout` computed for a child.

## Variables

### Instance variables

- **scaleFactor** (`Number`): scale to apply to the child, 1 by default.
- **isDirty** (`Boolean`): true when the scale changed and is not applied to the element yet.
"
Class {
	#name : #BlZoomableLayoutConstraints,
	#superclass : #BlLayoutConstraints,
	#instVars : [
		'scaleFactor',
		'isDirty'
	],
	#category : #'Bloc-LayoutZoomable-Core'
}

{ #category : #initialization }
BlZoomableLayoutConstraints >> initialize [
	super initialize.
	
	scaleFactor := 1.
	isDirty := false
]

{ #category : #testing }
BlZoomableLayoutConstraints >> isDirty [
	<return: #Boolean>

	^ isDirty
]

{ #category : #accessing }
BlZoomableLayoutConstraints >> isDirty: aBoolean [
	isDirty := aBoolean
]

{ #category : #accessing }
BlZoomableLayoutConstraints >> scaleFactor [
	^ scaleFactor
]

{ #category : #accessing }
BlZoomableLayoutConstraints >> scaleFactor: aNumber [
	scaleFactor = aNumber
		ifTrue: [ ^ self ].

	scaleFactor := aNumber.
	isDirty := true
]
