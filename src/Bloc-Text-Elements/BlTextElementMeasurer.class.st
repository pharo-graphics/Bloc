"
I am the abstract superclass of the objects that measure the paragraph of a `BlTextElement`.
I fill the paragraph with its measures, then a `BlTextElementMeasurementStrategy` computes the bounds from them.
"
Class {
	#name : #BlTextElementMeasurer,
	#superclass : #Object,
	#category : #'Bloc-Text-Elements-Measurement'
}

{ #category : #testing }
BlTextElementMeasurer class >> isAbstract [

	^ self == BlTextElementMeasurer
]

{ #category : #'host space - rendering' }
BlTextElementMeasurer >> measureTextParagraph: aBlTextParagraph of: aTextElement [
	self subclassResponsibility
]
