"
I am a transition between two numbers.

## Variables

### Instance variables

- **by** (`Number`): the step of the values: each one is rounded down to a multiple of it. It is nil when the values are not rounded.
"
Class {
	#name : #BlNumberTransition,
	#superclass : #BlTransition,
	#instVars : [
		'by'
	],
	#category : #'Bloc-Animation-Animation'
}

{ #category : #accessing }
BlNumberTransition >> by: aNumber [

	by := aNumber
]

{ #category : #pulse }
BlNumberTransition >> valueForStep: aNumber [

	| aValue |
	aValue := (to - from) * aNumber + from.
	^ by
		ifNil: [ aValue ]
		ifNotNil: [ (aValue / by) floor * by ]
]
