"
I represent the unit of a `BlValueWithUnit`, and convert a value of this unit into a length.
The result can depend on the value of the parent or on the global value, which are given as numbers or blocks.
Get my instances from my class side, such as `#em` or `#percent`.

## Variables

### Class instance variables

- **uniqueInstance** (`BlUnit`): the shared instance of each of my subclasses, created on demand.
"
Class {
	#name : #BlUnit,
	#superclass : #Object,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Basic-Units'
}

{ #category : #'instance creation' }
BlUnit class >> em [
	^ BlEmUnit uniqueInstance
]

{ #category : #testing }
BlUnit class >> isAbstract [

	^ self == BlUnit
]

{ #category : #'instance creation' }
BlUnit class >> percent [
	^ BlPercentUnit uniqueInstance
]

{ #category : #'instance creation' }
BlUnit class >> pt [
	^ BlPtUnit uniqueInstance
]

{ #category : #'instance creation' }
BlUnit class >> rem [
	^ BlRemUnit uniqueInstance
]

{ #category : #accessing }
BlUnit class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #comparing }
BlUnit >> = anObject [
	self == anObject ifTrue: [ ^ true ].
	^ self class = anObject class
]

{ #category : #comparing }
BlUnit >> hash [
	^ self class hash
]

{ #category : #accessing }
BlUnit >> resolveLengthForValue: aCurrentValueOrBlock parent: aParentValueOrBlock global: aGlobalValueOrBlock [
	<return: #Number>

	^ self subclassResponsibility
]
