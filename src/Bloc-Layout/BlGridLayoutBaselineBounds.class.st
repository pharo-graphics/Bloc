"
I am the bounds of a group of cells aligned on their baseline.
Unlike my superclass, I also remember the largest full size of the elements and I am never smaller than it. I never answer a negative offset.

## Variables

### Instance variables

- **size** (`Number`): largest full size of the included elements, before and after the baseline together.
"
Class {
	#name : #BlGridLayoutBaselineBounds,
	#superclass : #BlGridLayoutBounds,
	#instVars : [
		'size'
	],
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #accessing }
BlGridLayoutBaselineBounds >> includeBefore: newBefore after: newAfter [
	super includeBefore: newBefore after: newAfter.
	size := size max: (newBefore + newAfter).
]

{ #category : #accessing }
BlGridLayoutBaselineBounds >> offset: anElement alignment: anAlignment size: aSize [
	^ (super offset: anElement alignment: anAlignment size: aSize) max: 0
]

{ #category : #initialization }
BlGridLayoutBaselineBounds >> reset [
	super reset.
	size := UNDEFINED
]

{ #category : #accessing }
BlGridLayoutBaselineBounds >> size: min [
	^ (super size: min) max: size
]
