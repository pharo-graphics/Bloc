"
I am the announcer of a `BlText`, created only when somebody subscribes to the text.
Unlike a plain `Announcer`, my copy has its own registry, so a subscription on the copy of a text does not change the original.
"
Class {
	#name : #BlTextAnnouncer,
	#superclass : #Announcer,
	#category : #'Bloc-Text-Text'
}

{ #category : #copying }
BlTextAnnouncer >> postCopy [
	super postCopy.
	registry := registry copy.
]
