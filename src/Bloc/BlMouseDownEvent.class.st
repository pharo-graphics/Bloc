"
I am sent when a button of the mouse is pressed.
Listen to me to react to any button, or to one of my subclasses to react to a given button.
"
Class {
	#name : #BlMouseDownEvent,
	#superclass : #BlMousePickEvent,
	#category : #'Bloc-Events'
}

{ #category : #'instance creation' }
BlMouseDownEvent class >> button: aMouseButton [
	"Create a sample button down event for a given button for testing purposes"

	^ aMouseButton mouseDownEventClass new
		  button: aMouseButton;
		  position: 0 @ 0;
		  yourself
]

{ #category : #testing }
BlMouseDownEvent >> isMouseDown [
	^ true
]

{ #category : #sending }
BlMouseDownEvent >> sendTo: anObject [
	anObject mouseDownEvent: self
]
