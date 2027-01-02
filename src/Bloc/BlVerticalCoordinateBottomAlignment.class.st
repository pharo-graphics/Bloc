"
I align an element on a vertical coordinate counted from the bottom of its container, as a fraction of its height.
"
Class {
	#name : #BlVerticalCoordinateBottomAlignment,
	#superclass : #BlVerticalCoordinateAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlVerticalCoordinateBottomAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #translation }
BlVerticalCoordinateBottomAlignment >> translationOf: aBounds in: aContainerBounds [
	| aRelativeDelta anExpectedBottom |
		
	anExpectedBottom := aContainerBounds height * coordinate.
	aRelativeDelta := (relativeAlignment translationOf: (0@0 extent: 0@0) in: (0@0 extent: aBounds extent)) y.
	^ 0 @ (aContainerBounds height - aBounds height - anExpectedBottom + aBounds bottom - aRelativeDelta).
]
