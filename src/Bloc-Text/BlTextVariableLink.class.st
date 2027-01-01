"
I am the counterpart in Bloc of `TextVariableLink`, the link to a variable in a Pharo text.
I only mark the piece of text: I do not keep the variable given at my creation.
"
Class {
	#name : #BlTextVariableLink,
	#superclass : #BlTextLinkAttribute,
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #'instance creation' }
BlTextVariableLink class >> variableName: aString [
	^ self new
]
