"
I am the abstract superclass of the strategies that decide which bounds a measured `BlTextParagraph` takes in a `BlTextElement`.
I do not measure the text, this is the work of `BlTextElementMeasurer`.
My subclasses have no state, so each of them shares one instance.

## Variables
### Class instance variables
- **uniqueInstance** (`BlTextElementMeasurementStrategy`): the only instance of each subclass, created on demand.
"
Class {
	#name : #BlTextElementMeasurementStrategy,
	#superclass : #Object,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Text-Elements-Measurement'
}

{ #category : #cleanup }
BlTextElementMeasurementStrategy class >> cleanUp [
	super cleanUp.
	
	uniqueInstance := nil
]

{ #category : #testing }
BlTextElementMeasurementStrategy class >> isAbstract [

	^ self == BlTextElementMeasurementStrategy
]

{ #category : #accessing }
BlTextElementMeasurementStrategy class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #measuring }
BlTextElementMeasurementStrategy >> boundsOf: aParagraph [
	"Answer an instance of BlBounds corresponding to aParagraph."

	^ self subclassResponsibility
]
