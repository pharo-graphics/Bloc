"
I align an element on a vertical coordinate counted from the top of its container, as a fraction of its height.
"
Class {
	#name : #BlVerticalCoordinateTopAlignment,
	#superclass : #BlVerticalCoordinateAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlVerticalCoordinateTopAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #translation }
BlVerticalCoordinateTopAlignment >> translationOf: aBounds in: aContainerBounds [
	| aRelativeDelta anExpectedTop |
	
	anExpectedTop := aContainerBounds top + (aContainerBounds height * coordinate).
	aRelativeDelta := (relativeAlignment translationOf: (0@0 extent: 0@0) in: (0@0 extent: aBounds extent)) y.
	^ 0 @ (anExpectedTop - aBounds top - aRelativeDelta)
]
