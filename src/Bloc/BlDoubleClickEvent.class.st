"
I am sent, instead of a second click, when the same element is clicked twice with the same button.
The two clicks must be closer in time than `BlMouseProcessor class>>#dblClickDelay`, and their positions no further than `BlMouseProcessor class>>#doubleClickMaximumDistance`.
"
Class {
	#name : #BlDoubleClickEvent,
	#superclass : #BlMouseEvent,
	#category : #'Bloc-Events'
}

{ #category : #testing }
BlDoubleClickEvent >> isDoubleClick [
	^ true
]

{ #category : #sending }
BlDoubleClickEvent >> sendTo: anObject [
	anObject doubleClickEvent: self
]
