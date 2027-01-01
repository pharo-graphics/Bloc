"
I am the abstract superclass of the vertical alignments on a coordinate of the container, instead of one of its sides.

## Variables

### Instance variables

- **coordinate** (`Number`): the position in the container, as a fraction of its height, 0.0 by default.
- **relativeAlignment** (`BlElementAlignment`): the part of the element placed on the coordinate: its start, its center or its end.
"
Class {
	#name : #BlVerticalCoordinateAlignment,
	#superclass : #BlVerticalAlignment,
	#instVars : [
		'coordinate',
		'relativeAlignment'
	],
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlVerticalCoordinateAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #testing }
BlVerticalCoordinateAlignment class >> isAbstract [

	^ self == BlVerticalCoordinateAlignment
]

{ #category : #accessing }
BlVerticalCoordinateAlignment >> coordinate [
	^ coordinate
]

{ #category : #accessing }
BlVerticalCoordinateAlignment >> coordinate: anObject [
	coordinate := anObject
]

{ #category : #factory }
BlVerticalCoordinateAlignment >> directed: aBlLayoutDirection [
	^ aBlLayoutDirection of: self
]

{ #category : #initialization }
BlVerticalCoordinateAlignment >> initialize [
	super initialize.
	
	coordinate := 0.0.
	relativeAlignment := BlElementAlignment horizontal center
]

{ #category : #factory }
BlVerticalCoordinateAlignment >> leftToRight [
	^ self class new
		coordinate: coordinate;
		relativeAlignment: relativeAlignment leftToRight
]

{ #category : #accessing }
BlVerticalCoordinateAlignment >> relativeAlignment [
	^ relativeAlignment
]

{ #category : #accessing }
BlVerticalCoordinateAlignment >> relativeAlignment: anObject [
	relativeAlignment := anObject
]

{ #category : #factory }
BlVerticalCoordinateAlignment >> rightToLeft [
	^ self class new
		coordinate: coordinate;
		relativeAlignment: relativeAlignment rightToLeft
]
