"
I give to an event a random position in the space, just outside of the bounds of the target element.
Choose me with `BlDevScripterFireEventStep>>#outside`.
"
Class {
	#name : #BlDevScripterEventOutsidePosition,
	#superclass : #BlDevScripterEventPosition,
	#category : #'Bloc-Scripter-Scripter-Event Positions'
}

{ #category : #'debug - simulation' }
BlDevScripterEventOutsidePosition >> locationOutside: anElement [
	"Return a random space location outside of element bounds"	
	| theBounds aPosition |
	
	theBounds := anElement bounds inSpace bounds.
	aPosition := {
		theBounds topRight - (theBounds width asInteger atRandom @ 100 atRandom).
		theBounds topRight + (100 atRandom @ theBounds height asInteger atRandom).
		theBounds bottomLeft + (theBounds width asInteger atRandom @ 100 atRandom).
		theBounds bottomLeft - (100 atRandom @ theBounds height asInteger atRandom).
	}	atRandom.
		
	self
		assert: [ (theBounds containsPoint: aPosition) not ]
		description: [ 'Point must be outside of the bounds' ].
		
	^ aPosition
]

{ #category : #setup }
BlDevScripterEventOutsidePosition >> updateEventPosition: aBlEvent in: anElement [
	| aPosition |
	aPosition := self locationOutside: anElement.
	aBlEvent position: aPosition.
]
