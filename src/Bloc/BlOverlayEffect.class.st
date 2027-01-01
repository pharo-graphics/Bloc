"
I am the abstract superclass of the effects that cover an element with a paint.
The Alexandrie backend draws none of them.

## Variables

### Instance variables

- **paint** (`BlPaint` or `Color`): the paint of the overlay, transparent by default.
"
Class {
	#name : #BlOverlayEffect,
	#superclass : #BlElementEffect,
	#instVars : [
		'paint'
	],
	#category : #'Bloc-Effect'
}

{ #category : #initialization }
BlOverlayEffect >> initialize [
	super initialize.
	
	paint := Color transparent
]

{ #category : #accessing }
BlOverlayEffect >> paint [
	^ paint
]

{ #category : #accessing }
BlOverlayEffect >> paint: anObject [
	paint := anObject
]
