"
I align an element on a coordinate counted from the end of its container.
In the left to right direction I become a `BlHorizontalCoordinateRightAlignment`.
"
Class {
	#name : #BlHorizontalCoordinateEndAlignment,
	#superclass : #BlHorizontalCoordinateAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlHorizontalCoordinateEndAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #factory }
BlHorizontalCoordinateEndAlignment >> leftToRight [
	^ BlHorizontalCoordinateRightAlignment new
		coordinate: coordinate;
		relativeAlignment: relativeAlignment leftToRight
]
