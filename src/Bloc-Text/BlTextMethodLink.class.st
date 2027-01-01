"
I am the counterpart in Bloc of `TextMethodLink`, the link to a method in a Pharo text.
I only mark the piece of text: I do not keep the method given at my creation.
"
Class {
	#name : #BlTextMethodLink,
	#superclass : #BlTextLinkAttribute,
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #'instance creation' }
BlTextMethodLink class >> selector: aSymbol [
	^ self new
]
