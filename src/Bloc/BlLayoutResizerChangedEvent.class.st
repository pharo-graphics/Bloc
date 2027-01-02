"
I am sent by an element when `TBlLayoutResizable>>#resizerDo:` changes its horizontal or vertical resizer.
I am sent before the new layout is requested.
"
Class {
	#name : #BlLayoutResizerChangedEvent,
	#superclass : #BlEvent,
	#category : #'Bloc-Layouts-Support'
}

{ #category : #sending }
BlLayoutResizerChangedEvent >> sendTo: anObject [

	anObject layoutResizerChangedEvent: self
]
