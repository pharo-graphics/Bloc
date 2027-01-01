"
I am the counterpart in Bloc of `TextClassLink`, the link to a class in a Pharo text.
I only mark the piece of text: I do not keep the class given at my creation.
"
Class {
	#name : #BlTextClassLink,
	#superclass : #BlTextLinkAttribute,
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #'instance creation' }
BlTextClassLink class >> class: aClass [
	^ self new
]

{ #category : #'instance creation' }
BlTextClassLink class >> className: aString [
	^ self new
]
