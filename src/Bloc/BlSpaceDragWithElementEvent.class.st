"
I am the abstract superclass of the space drag events that also know the drop target, in addition to the delegate.

## Variables

### Instance variables

- **element** (`BlElement`): the element under the mouse, whose `BlDropHandler` created me.
"
Class {
	#name : #BlSpaceDragWithElementEvent,
	#superclass : #BlSpaceDragWithDelegateEvent,
	#instVars : [
		'element'
	],
	#category : #'Bloc-Events'
}

{ #category : #accessing }
BlSpaceDragWithElementEvent >> element [

	^ element
]

{ #category : #accessing }
BlSpaceDragWithElementEvent >> element: anObject [

	element := anObject
]
