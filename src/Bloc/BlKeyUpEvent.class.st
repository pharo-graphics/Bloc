"
I am sent when a key is released.
When the window loses the focus, `BlKeyboardProcessor>>#processWindowFocusOut:` also creates me for each key still pressed, because the real release will not be received.
"
Class {
	#name : #BlKeyUpEvent,
	#superclass : #BlKeyboardEvent,
	#category : #'Bloc-Events'
}

{ #category : #sending }
BlKeyUpEvent >> sendTo: anObject [
	anObject keyUpEvent: self
]
