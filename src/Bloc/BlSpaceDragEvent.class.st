"
I am the abstract superclass of the events that a space receives during a drag and drop.

## Variables

### Instance variables

- **position** (`Point`): the position of the mouse in the space.
"
Class {
	#name : #BlSpaceDragEvent,
	#superclass : #BlSpaceEvent,
	#instVars : [
		'position'
	],
	#category : #'Bloc-Events'
}

{ #category : #accessing }
BlSpaceDragEvent >> position [
	^ position
]

{ #category : #accessing }
BlSpaceDragEvent >> position: anObject [
	position := anObject
]
