"
I am the error signaled when a position or a size is converted between logical and physical units with a scale factor that is zero, negative or infinite.

## Variables

### Instance variables

- **scaleFactor** (`Number`): the scale factor that was refused, shown in my description.
"
Class {
	#name : #BlWrongScaleFactor,
	#superclass : #Error,
	#instVars : [
		'scaleFactor'
	],
	#category : #'Bloc-Display-Errors'
}

{ #category : #'instance creation' }
BlWrongScaleFactor class >> scaleFactor: aNumber [
	^ self new scaleFactor: aNumber
]

{ #category : #accessing }
BlWrongScaleFactor >> description [

	^ 'Wrong scale factor',  (scaleFactor
		ifNotNil: [ ' ({1})' format: { scaleFactor } ]
		ifNil: [ '' ])
]

{ #category : #accessing }
BlWrongScaleFactor >> scaleFactor: aNumber [
	scaleFactor := aNumber
]
