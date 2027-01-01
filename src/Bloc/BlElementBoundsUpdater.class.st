"
I collect the changes of position and extent of the elements during a layout, to notify each element once.
An element that changes several times has only one `BlElementBoundsUpdaterChange`.
`commitChanges` notifies the deepest elements first, then tells the moved elements and all the elements below them that their position in the space changed.

## Variables

### Instance variables

- **changes** (`IdentityDictionary`): the `BlElementBoundsUpdaterChange` of each changed `BlElement`.
"
Class {
	#name : #BlElementBoundsUpdater,
	#superclass : #Object,
	#instVars : [
		'changes'
	],
	#category : #'Bloc-Basic-Bounds'
}

{ #category : #'api - changes' }
BlElementBoundsUpdater >> changeExtentFrom: aPreviousExtent to: aNewExtent of: anElement [
	(changes
		at: anElement
		ifAbsentPut: [ BlElementBoundsUpdaterChange new element: anElement ])
			changeExtentFrom: aPreviousExtent to: aNewExtent
]

{ #category : #'api - changes' }
BlElementBoundsUpdater >> changePositionFrom: aPreviousPosition to: aNewPosition of: anElement [

	(changes
		at: anElement
		ifAbsentPut: [ BlElementBoundsUpdaterChange new element: anElement ])
			changePositionFrom: aPreviousPosition to: aNewPosition
]

{ #category : #'change reporting' }
BlElementBoundsUpdater >> commitChanges [

	| theAssociations theElements theRoots |
	
	changes associations ifEmpty: [ ^ self ].
		
	theAssociations := changes associations sorted: [ :a :b | a value compositionDepth > b value compositionDepth ].
	theAssociations do: [ :eachAssociation | eachAssociation value commitLocalChanges ].
	theElements := theAssociations 
							select: [ :eachAssociation | eachAssociation value isPositionChanged ]
		               thenCollect: [ :eachAssociation | eachAssociation key ].
	theElements ifEmpty: [ ^ self ].
	
	theRoots := self extractRoots: theElements.
	theRoots do: [ :eachRootElement |
		eachRootElement withAllChildrenBreadthFirstDo: [ :eachChild | eachChild onPositionInSpaceChanged ] ]
]

{ #category : #'private - changes' }
BlElementBoundsUpdater >> extractRoots: aSetOfElements [

	| roots |
	roots := IdentitySet withAll: aSetOfElements.
	aSetOfElements do: [ :each |
			| current |
			current := each parent.
			[ current isNil ] whileFalse: [
					current := (roots includes: current)
						           ifTrue: [
								           roots remove: each ifAbsent: [ ].
								           nil ]
						           ifFalse: [ current parent ] ] ].
	^ roots
]

{ #category : #testing }
BlElementBoundsUpdater >> hasChanges [ 

	^ changes isNotEmpty
]

{ #category : #testing }
BlElementBoundsUpdater >> hasExtentChanges [ 

	^ changes anySatisfy: [ :c | c isExtentChanged ]
]

{ #category : #testing }
BlElementBoundsUpdater >> hasPositionChanges [ 

	^ changes anySatisfy: [ :c | c isPositionChanged ]
]

{ #category : #initialization }
BlElementBoundsUpdater >> initialize [
	super initialize.
	
	changes := IdentityDictionary new.
]
