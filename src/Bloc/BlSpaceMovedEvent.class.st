"
I am sent by a space when its window moves.

## Variables

### Instance variables

- **position** (`Point`): the new position of the window.
"
Class {
	#name : #BlSpaceMovedEvent,
	#superclass : #BlSpaceEvent,
	#instVars : [
		'position'
	],
	#category : #'Bloc-Events-Type-Space'
}

{ #category : #accessing }
BlSpaceMovedEvent >> position [
	^ position
]

{ #category : #accessing }
BlSpaceMovedEvent >> position: anObject [
	position := anObject
]

{ #category : #sending }
BlSpaceMovedEvent >> sendTo: anObject [
	anObject spaceMovedEvent: self
]
