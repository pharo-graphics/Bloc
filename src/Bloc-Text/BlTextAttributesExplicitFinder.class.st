"
I know my attributes in advance, and all of them cover the same single interval.
`BlSpan` uses me, because all the characters of a span have the same attributes.

## Variables
### Instance variables
- **attributes** (`Set` of `BlTextAttribute`): the attributes I can find.
- **interval** (`Interval`): the indices covered by all my attributes.
"
Class {
	#name : #BlTextAttributesExplicitFinder,
	#superclass : #Object,
	#traits : 'TBlTextAttributesFinder',
	#classTraits : 'TBlTextAttributesFinder classTrait',
	#instVars : [
		'attributes',
		'interval'
	],
	#category : #'Bloc-Text-Text-Attributes Finder'
}

{ #category : #enumerating }
BlTextAttributesExplicitFinder >> findAttribute: aBlTextAttribute indicesDo: aBlock [	
	(attributes includes: aBlTextAttribute)
		ifFalse: [ ^ self ].
		
	aBlock
		cull: interval first
		cull: interval last
		cull: aBlTextAttribute
]

{ #category : #enumerating }
BlTextAttributesExplicitFinder >> findAttributesSuchThat: aFilterBlock indicesDo: anIterationBlock [
	attributes select: aFilterBlock thenDo: [ :eachAttribute |
		anIterationBlock
			cull: interval first
			cull: interval last
			cull: eachAttribute ]
]

{ #category : #initialization }
BlTextAttributesExplicitFinder >> initializeForAttributes: aCollectionOfAttributes interval: anInterval [
	attributes := aCollectionOfAttributes asSet.
	interval := anInterval
]
