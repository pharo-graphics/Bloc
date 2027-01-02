"
I am sent by `BlInfiniteDecoration>>#updateComputedBoundsIn:with:` to the infinite element when the bounds of one of its decorations change.

## Variables

### Instance variables

- **decoration** (`BlInfiniteDecoration`): the decoration whose bounds changed.
"
Class {
	#name : #BlInfiniteDecorationBoundsChangedEvent,
	#superclass : #BlEvent,
	#instVars : [
		'decoration'
	],
	#category : #'Bloc-Infinite-Events'
}

{ #category : #accessing }
BlInfiniteDecorationBoundsChangedEvent >> decoration [

	^ decoration
]

{ #category : #accessing }
BlInfiniteDecorationBoundsChangedEvent >> decoration: aBlDesoration [

	decoration := aBlDesoration
]

{ #category : #sending }
BlInfiniteDecorationBoundsChangedEvent >> sendTo: anObject [

	anObject infiniteDecorationBoundsChangedEvent: self
]
