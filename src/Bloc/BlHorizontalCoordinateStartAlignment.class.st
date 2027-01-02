"
I align an element on a coordinate counted from the start of its container.
I become a `BlHorizontalCoordinateLeftAlignment` in the left to right direction, and a `BlHorizontalCoordinateRightAlignment` in the right to left direction.
"
Class {
	#name : #BlHorizontalCoordinateStartAlignment,
	#superclass : #BlHorizontalCoordinateAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlHorizontalCoordinateStartAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #factory }
BlHorizontalCoordinateStartAlignment >> leftToRight [
	^ BlHorizontalCoordinateLeftAlignment new
		coordinate: coordinate;
		relativeAlignment: relativeAlignment leftToRight
]

{ #category : #factory }
BlHorizontalCoordinateStartAlignment >> rightToLeft [
	^ BlHorizontalCoordinateRightAlignment new
		coordinate: coordinate;
		relativeAlignment: relativeAlignment rightToLeft
]
