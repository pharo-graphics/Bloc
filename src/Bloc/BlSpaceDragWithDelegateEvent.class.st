"
I am the abstract superclass of the space drag events that know the delegate of the drag and drop.

## Variables

### Instance variables

- **delegate** (`BlDragDelegate` or `BlDropDelegate`): the delegate of the drag when the drag starts, the delegate of the drop target for the next events.
"
Class {
	#name : #BlSpaceDragWithDelegateEvent,
	#superclass : #BlSpaceDragEvent,
	#instVars : [
		'delegate'
	],
	#category : #'Bloc-Events'
}

{ #category : #accessing }
BlSpaceDragWithDelegateEvent >> delegate [

	^ delegate
]

{ #category : #accessing }
BlSpaceDragWithDelegateEvent >> delegate: anObject [

	delegate := anObject
]
