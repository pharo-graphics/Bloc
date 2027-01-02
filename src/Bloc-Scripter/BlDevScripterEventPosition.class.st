"
I give its position to an event fired by `BlDevScripterFireEventStep`, relatively to the target element.
I am also the default of this step: I leave the event as it is. My subclasses set a real position.
"
Class {
	#name : #BlDevScripterEventPosition,
	#superclass : #Object,
	#category : #'Bloc-Scripter-Scripter-Event Positions'
}

{ #category : #setup }
BlDevScripterEventPosition >> updateEventPosition: aBlEvent in: anElement [
]

{ #category : #setup }
BlDevScripterEventPosition >> updatePositionIn: anElement [
]
