"
I am sent by a space at the end of the event phase (`BlSpaceFrameEventPhase`), when the events of the queue and the generated mouse events are processed.
"
Class {
	#name : #BlSpaceEventsProcessedEvent,
	#superclass : #BlSpacePhaseEvent,
	#category : #'Bloc-Events-Type-Space'
}

{ #category : #sending }
BlSpaceEventsProcessedEvent >> sendTo: anObject [
	anObject spaceEventsProcessedEvent: self
]
