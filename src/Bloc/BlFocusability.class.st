"
I am the strategy that decides whether an element, its descendants or both can receive the focus.
`BlElement` keeps one of my subclasses among its visuals, and a focus search asks me for the candidates with `#focusables:along:of:`.
My instances have no state and are shared: get them from my class side.

## Variables

### Class instance variables

- **after** (`BlFocusabilityAfter`): the shared instance answered by `#after`, created on demand.
- **before** (`BlFocusabilityBefore`): the shared instance answered by `#before`, created on demand.
- **block** (`BlFocusabilityBlock`): the shared instance answered by `#block`, created on demand.
- **none** (`BlFocusabilityNone`): the shared instance answered by `#none`, created on demand.
- **ignore** (`BlFocusabilityIgnore`): the shared instance answered by `#ignore`, created on demand.
"
Class {
	#name : #BlFocusability,
	#superclass : #Object,
	#classInstVars : [
		'after',
		'before',
		'block',
		'none',
		'ignore'
	],
	#category : #'Bloc-Basic-Properties'
}

{ #category : #accessing }
BlFocusability class >> after [
	^ after ifNil: [ after := BlFocusabilityAfter new ]
]

{ #category : #accessing }
BlFocusability class >> before [
	^ before ifNil: [ before := BlFocusabilityBefore new ]
]

{ #category : #accessing }
BlFocusability class >> block [
	^ block ifNil: [ block := BlFocusabilityBlock new ]
]

{ #category : #cleanup }
BlFocusability class >> cleanUp [
	super cleanUp.
	
	before := nil.
	after := nil.
	block := nil.
	none := nil.
	ignore := nil
]

{ #category : #accessing }
BlFocusability class >> ignore [
	^ ignore ifNil: [ ignore := BlFocusabilityIgnore new ]
]

{ #category : #testing }
BlFocusability class >> isAbstract [

	^ self == BlFocusability
]

{ #category : #accessing }
BlFocusability class >> none [
	^ none ifNil: [ none := BlFocusabilityNone new ]
]

{ #category : #comparing }
BlFocusability >> = anObject [
	self == anObject
		ifTrue: [ ^ true ].
	^ self class = anObject class
]

{ #category : #focus }
BlFocusability >> focusables: anOrderedCollection along: aBlFocusSearchDirection of: anElement [
	"Add focusable elements that are descendants of a given element (possibly including anElement) to anOrderedCollection"

	self subclassResponsibility
]

{ #category : #comparing }
BlFocusability >> hash [
	^ self class hash
]
