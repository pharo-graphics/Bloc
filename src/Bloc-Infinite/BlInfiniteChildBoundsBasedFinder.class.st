"
I find a child of an infinite element by its bounds. I get the children from a `BlInfiniteLayout`, and I include their decorations and margins in their bounds.

## Variables

### Instance variables

- **layout** (`BlInfiniteLayout`): the layout whose children I search.
"
Class {
	#name : #BlInfiniteChildBoundsBasedFinder,
	#superclass : #BlChildBoundsBasedFinder,
	#instVars : [
		'layout'
	],
	#category : #'Bloc-Infinite-Layout'
}

{ #category : #testing }
BlInfiniteChildBoundsBasedFinder class >> isAbstract [

	^ self == BlInfiniteChildBoundsBasedFinder
]

{ #category : #accessing }
BlInfiniteChildBoundsBasedFinder >> childAt: anIndex [
	
	^ layout childAt: anIndex
]

{ #category : #accessing }
BlInfiniteChildBoundsBasedFinder >> layout [

	^ layout
]

{ #category : #accessing }
BlInfiniteChildBoundsBasedFinder >> layout: anObject [

	layout := anObject
]
