"
I place a child just above its anchor: its bottom touches the top of the anchor.

## Variables

### Instance variables

- **anchorNode** (`BlElement`): anchor. I am only asked for its constraints, with which `BlRelativeLayout` finds the layout node of the anchor.
"
Class {
	#name : #BlRelativeLayoutPositionAbove,
	#superclass : #BlRelativeLayoutPosition,
	#instVars : [
		'anchorNode'
	],
	#category : #'Bloc-Layout-Relative'
}

{ #category : #accessing }
BlRelativeLayoutPositionAbove >> anchorNode [
	^ anchorNode
]

{ #category : #accessing }
BlRelativeLayoutPositionAbove >> anchorNode: anObject [
	anchorNode := anObject
]

{ #category : #translation }
BlRelativeLayoutPositionAbove >> translationOf: aBounds relativeTo: anAnchorBounds [
	<return: #Point>
	
	^ 0 @ (anAnchorBounds top - aBounds bottom)
]
