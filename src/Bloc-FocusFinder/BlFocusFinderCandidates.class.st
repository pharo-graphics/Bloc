"
I collect the elements that can receive the focus. `BlFocusFinder` gives me to its root element, which fills me with its focusable children, then asks a `BlFocusSearchDirection` to choose one of them.

## Variables

### Instance variables

- **candidates** (`OrderedCollection of BlElement`): the elements that can receive the focus.
"
Class {
	#name : #BlFocusFinderCandidates,
	#superclass : #Object,
	#instVars : [
		'candidates'
	],
	#category : #'Bloc-FocusFinder-Core'
}

{ #category : #adding }
BlFocusFinderCandidates >> add: anElement [

	candidates add: anElement
]

{ #category : #accessing }
BlFocusFinderCandidates >> candidates [

	^ candidates
]

{ #category : #enumerating }
BlFocusFinderCandidates >> do: aBlock [

	candidates do: aBlock
]

{ #category : #initialization }
BlFocusFinderCandidates >> initialize [

	super initialize.

	candidates := OrderedCollection new
]

{ #category : #testing }
BlFocusFinderCandidates >> isEmpty [

	^ self size isZero
]

{ #category : #accessing }
BlFocusFinderCandidates >> size [
	
	^ candidates size
]
