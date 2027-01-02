"
I draw a border around the shape of the characters, below or above the text.

## Variables
### Instance variables
- **border** (`BlBorder`): the border to draw, with its paint, width and style.
- **isAbove** (`Boolean`): whether the border is drawn above the text. False by default, the border is then below the text.
"
Class {
	#name : #BlTextBorderAttribute,
	#superclass : #BlTextAttribute,
	#instVars : [
		'border',
		'isAbove'
	],
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #'instance creation' }
BlTextBorderAttribute class >> border: aBlBorder above: aBoolean [

	^ self new
		border: aBlBorder;
		above: aBoolean;
		yourself
]

{ #category : #testing }
BlTextBorderAttribute >> above: aBoolean [

	isAbove := aBoolean
]

{ #category : #accessing }
BlTextBorderAttribute >> border [

	^ border
]

{ #category : #accessing }
BlTextBorderAttribute >> border: aBlBorder [

	border := aBlBorder
]

{ #category : #comparing }
BlTextBorderAttribute >> equals: anotherAttribute [

	^ border = anotherAttribute border and: [ isAbove = anotherAttribute isAbove ]
]

{ #category : #initialization }
BlTextBorderAttribute >> initialize [

	super initialize.
	
	isAbove := false
]

{ #category : #testing }
BlTextBorderAttribute >> isAbove [

	^ isAbove
]

{ #category : #printing }
BlTextBorderAttribute >> printOn: aStream [

	aStream nextPutAll: (isAbove
		ifTrue: [ 'border-above: ' ]
		ifFalse: [ 'border-below: ' ]).

	aStream print: border
]
