"
I apply several effects to an element, in the order of my collection.
I want a composition layer when one of them does.

## Variables

### Instance variables

- **effects** (`OrderedCollection` of `BlElementEffect`): the effects to apply.
"
Class {
	#name : #BlCompositeEffect,
	#superclass : #BlElementEffect,
	#instVars : [
		'effects'
	],
	#category : #'Bloc-Effect'
}

{ #category : #'as yet unclassified' }
BlCompositeEffect class >> effects: aCollection [
	^ self new
		addAll: aCollection;
		yourself
]

{ #category : #adding }
BlCompositeEffect >> addAll: aCollection [
	effects addAll: aCollection
]

{ #category : #geometry }
BlCompositeEffect >> computeBounds: aBlBounds [

	effects do: [ :each | each computeBounds: aBlBounds ].
	^ aBlBounds
]

{ #category : #initialization }
BlCompositeEffect >> initialize [

	super initialize.
	effects := OrderedCollection new
]

{ #category : #testing }
BlCompositeEffect >> wantsCompositionLayer [

	^ effects anySatisfy: [ :each | each wantsCompositionLayer ]
]
