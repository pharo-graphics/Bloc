"
I am the default measurer of `BlTextElement`.
I ask the space of the element when it is attached to a scene graph, or else the preferred `BlHostRenderer`, which measures offscreen.

## Variables
### Class instance variables
- **uniqueInstance** (`BlTextElementHostMeasurer`): my only instance, created on demand.
"
Class {
	#name : #BlTextElementHostMeasurer,
	#superclass : #BlTextElementMeasurer,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Text-Elements-Measurement'
}

{ #category : #accessing }
BlTextElementHostMeasurer class >> uniqueInstance [

	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #'host space - rendering' }
BlTextElementHostMeasurer >> measureTextParagraph: aBlTextParagraph of: aTextElement [

	aTextElement isAttachedToSceneGraph
		ifTrue: [
			aTextElement space measureTextParagraph: aBlTextParagraph ]
		ifFalse: [
			BlHostRenderer preferableClass offscreenMeasureTextParagraph: aBlTextParagraph ]

]
