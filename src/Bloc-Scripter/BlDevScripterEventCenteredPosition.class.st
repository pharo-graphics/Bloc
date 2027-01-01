"
I place a fired event in the center of its target element.
"
Class {
	#name : #BlDevScripterEventCenteredPosition,
	#superclass : #BlDevScripterEventPosition,
	#category : #'Bloc-Scripter-Scripter-Event Positions'
}

{ #category : #setup }
BlDevScripterEventCenteredPosition >> updateEventPosition: aBlEvent in: anElement [
	| aPosition |
	aPosition := anElement bounds inSpace center.
	aBlEvent position: aPosition.
]
