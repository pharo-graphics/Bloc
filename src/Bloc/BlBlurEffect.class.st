"
I am the abstract superclass of the blur effects.
The Alexandrie backend draws none of them.

## Variables

### Instance variables

- **radius** (`Number`): the standard deviation of the gaussian blur.
"
Class {
	#name : #BlBlurEffect,
	#superclass : #BlElementEffect,
	#instVars : [
		'radius'
	],
	#category : #'Bloc-Effect'
}

{ #category : #'instance creation' }
BlBlurEffect class >> radius: aNumber [
	^ self new
		radius: aNumber;
		yourself
]

{ #category : #accessing }
BlBlurEffect >> radius [
	^ radius
]

{ #category : #accessing }
BlBlurEffect >> radius: aNumber [
	"Set standart deviation of gaussian blur"
	radius := aNumber
]
