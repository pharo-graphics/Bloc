"
I am the abstract superclass of the horizontal alignments on a coordinate of the container, instead of one of its sides.

## Variables

### Instance variables

- **coordinate** (`Number`): the position in the container, as a fraction of its width, 0.0 by default.
- **relativeAlignment** (`BlElementAlignment`): the part of the element placed on the coordinate: its start, its center or its end.
"
Class {
	#name : #BlHorizontalCoordinateAlignment,
	#superclass : #BlHorizontalAlignment,
	#instVars : [
		'coordinate',
		'relativeAlignment'
	],
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlHorizontalCoordinateAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #testing }
BlHorizontalCoordinateAlignment class >> isAbstract [

	^ self == BlHorizontalCoordinateAlignment
]

{ #category : #accessing }
BlHorizontalCoordinateAlignment >> coordinate [
	^ coordinate
]

{ #category : #accessing }
BlHorizontalCoordinateAlignment >> coordinate: anObject [
	coordinate := anObject
]

{ #category : #factory }
BlHorizontalCoordinateAlignment >> directed: aBlLayoutDirection [
	^ aBlLayoutDirection of: self
]

{ #category : #initialization }
BlHorizontalCoordinateAlignment >> initialize [

	super initialize.

	coordinate := 0.0.
	relativeAlignment := BlElementAlignment vertical center
]

{ #category : #factory }
BlHorizontalCoordinateAlignment >> leftToRight [
	^ self class new
		coordinate: coordinate;
		relativeAlignment: relativeAlignment leftToRight
]

{ #category : #accessing }
BlHorizontalCoordinateAlignment >> relativeAlignment [
	^ relativeAlignment
]

{ #category : #accessing }
BlHorizontalCoordinateAlignment >> relativeAlignment: anObject [
	relativeAlignment := anObject
]

{ #category : #factory }
BlHorizontalCoordinateAlignment >> rightToLeft [
	^ self class new
		coordinate: coordinate;
		relativeAlignment: relativeAlignment rightToLeft 
]
