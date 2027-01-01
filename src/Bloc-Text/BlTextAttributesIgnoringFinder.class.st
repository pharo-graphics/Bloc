"
I never find any attribute.
`BlEmptyText` uses me, because it has no character to style.
"
Class {
	#name : #BlTextAttributesIgnoringFinder,
	#superclass : #Object,
	#traits : 'TBlTextAttributesFinder',
	#classTraits : 'TBlTextAttributesFinder classTrait',
	#category : #'Bloc-Text-Text-Attributes Finder'
}

{ #category : #enumerating }
BlTextAttributesIgnoringFinder >> findAttribute: aBlTextAttribute indicesDo: aBlock [
]

{ #category : #enumerating }
BlTextAttributesIgnoringFinder >> findAttributesSuchThat: aFilterBlock indicesDo: anIterationBlock [
]
