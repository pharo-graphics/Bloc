"
I am the abstract superclass of the ways to draw an element in the composition layers of a space.
An element keeps one of my instances in its visuals.

## Variables

### Class instance variables

- **uniqueInstance** (`BlCompositingMode`): the only instance of each concrete subclass, nil until the first use.
"
Class {
	#name : #BlCompositingMode,
	#superclass : #Object,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Basic-Support'
}

{ #category : #testing }
BlCompositingMode class >> isAbstract [

	^ self == BlCompositingMode
]

{ #category : #accessing }
BlCompositingMode class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #testing }
BlCompositingMode >> wantsBufferedLayer [
	^ self subclassResponsibility
]

{ #category : #testing }
BlCompositingMode >> wantsCompositionLayer [
	^ self subclassResponsibility
]
