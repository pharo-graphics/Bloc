"
I am the shared pool of Bloc-Infinite, with the values used for an unknown item and the scroll states of an infinite element.

## Variables

### Shared variables

- **NoPosition** (`Integer`): `0`, used instead of `nil` when a position in the data source is not defined.
- **NoId** (`Integer`): `0`, used instead of `nil` when the identifier of an item is not defined.
- **ScrollIdle** (`Symbol`): the state of an element that does not scroll.
- **ScrollDragging** (`Symbol`): the state of an element that the user scrolls.
- **ScrollSettling** (`Symbol`): the state of an element that an animation scrolls to its final position.
"
Class {
	#name : #BlInfiniteConstants,
	#superclass : #SharedPool,
	#classVars : [
		'NoId',
		'NoPosition',
		'ScrollDragging',
		'ScrollIdle',
		'ScrollSettling'
	],
	#category : #'Bloc-Infinite-Core'
}

{ #category : #'class initialization' }
BlInfiniteConstants class >> initialize [
	
	NoPosition := 0. "I am used (instead of nil) when data source position is undefined"
	NoId := 0. "I am used (instead of nil) when item id is undefined"

	ScrollIdle := #idle.
	ScrollDragging := #dragging.
	ScrollSettling := #settling
]
