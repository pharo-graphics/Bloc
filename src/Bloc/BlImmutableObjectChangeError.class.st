"
I am signalled by the setters of an immutable object, such as a `BlBorder` or a `BlPaintBackground`, when it already has its value.

## Variables

### Instance variables

- **object** (`Object`): the immutable object.
"
Class {
	#name : #BlImmutableObjectChangeError,
	#superclass : #Error,
	#instVars : [
		'object'
	],
	#category : #'Bloc-Basic-Errors'
}

{ #category : #'instance creation' }
BlImmutableObjectChangeError class >> object: anObject [
	^ self new object: anObject
]

{ #category : #accessing }
BlImmutableObjectChangeError >> description [
	^ self object printString, ' is immutable and can not be changed'
]

{ #category : #accessing }
BlImmutableObjectChangeError >> object [
	^ object
]

{ #category : #accessing }
BlImmutableObjectChangeError >> object: anObject [
	object := anObject
]
