"
I am the abstract superclass of the operations on a text, such as a search or a trim.
I am an object and not a method of `BlText`, so an operation can be configured before it is run.

## Variables
### Instance variables
- **text** (`BlText`): the text on which I work. An empty text when nothing was given.
"
Class {
	#name : #BlTextOperator,
	#superclass : #Object,
	#traits : 'TBlDebug',
	#classTraits : 'TBlDebug classTrait',
	#instVars : [
		'text'
	],
	#category : #'Bloc-Text-Text-Operator'
}

{ #category : #accessing }
BlTextOperator >> text [
	<return: #BlText>
	^ text ifNil: [ text := '' asRopedText ]
]

{ #category : #accessing }
BlTextOperator >> text: aBlText [
	text := aBlText asRopedText 
]
