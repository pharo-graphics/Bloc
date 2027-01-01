"
I combine several types of decoration, for a text that has for example an underline and a line through.
Sending me `#|` changes me and does not create a new type.

## Variables
### Instance variables
- **types** (`Set` of `BlTextDecorationType`): the types I combine.
"
Class {
	#name : #BlTextDecorationCompositeType,
	#superclass : #BlTextDecorationType,
	#instVars : [
		'types'
	],
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #comparing }
BlTextDecorationCompositeType >> = anObject [
	"Answer whether the receiver and anObject represent the same object."

	self == anObject
		ifTrue: [ ^ true ].
	self class = anObject class
		ifFalse: [ ^ false ].
	^ types = anObject types
]

{ #category : #adding }
BlTextDecorationCompositeType >> addType: aBlTextDecorationType [
	types add: aBlTextDecorationType
]

{ #category : #testing }
BlTextDecorationCompositeType >> hasTypes [
	^ types isNotEmpty
]

{ #category : #comparing }
BlTextDecorationCompositeType >> hash [
	"Answer an integer value that is related to the identity of the receiver."

	^ types hash
]

{ #category : #initialization }
BlTextDecorationCompositeType >> initialize [
	super initialize.
	
	types := Set new
]

{ #category : #printing }
BlTextDecorationCompositeType >> printOn: aStream [
	"Append a sequence of characters to aStream that identify the receiver."

	aStream
		nextPutAll: 'Types: ';
		nextPut: ${.
	
	types
		do: [ :eachType | aStream print: eachType ]
		separatedBy: [ aStream nextPutAll: ' | ' ].

	aStream	
		space;
		nextPut: $}
]

{ #category : #printing }
BlTextDecorationCompositeType >> storeOn: aStream [
	aStream
		nextPut: $(.
		
	(self typeCount = 0 or: [ self typeCount = 1 ])
		ifTrue: [ aStream nextPutAll: self class name; space; nextPutAll: #new ].
	
	self typeCount = 1
		ifTrue: [ aStream space; nextPutAll: #addType:; space; store: types anyOne ].
		
	self typeCount > 1
		ifTrue: [
			types
				do: [ :eachType | aStream store: eachType ]
				separatedBy: [ aStream space; nextPutAll: #|; space ] ].
	
	aStream nextPut: $)
]

{ #category : #accessing }
BlTextDecorationCompositeType >> typeCount [
	^ types size
]

{ #category : #accessing }
BlTextDecorationCompositeType >> types [
	^ types
]

{ #category : #enumerating }
BlTextDecorationCompositeType >> typesDo: aBlock [
	self types do: [ :eachType | eachType typesDo: aBlock ]
]

{ #category : #'api - composition' }
BlTextDecorationCompositeType >> withLineThrough [
	self addType: self class lineThrough
]

{ #category : #'api - composition' }
BlTextDecorationCompositeType >> withOverline [
	self addType: self class overline
]

{ #category : #'api - composition' }
BlTextDecorationCompositeType >> withUnderline [
	self addType: self class underline
]

{ #category : #'logical operations' }
BlTextDecorationCompositeType >> | anOtherDecorationType [
	^ self addType: anOtherDecorationType
]
