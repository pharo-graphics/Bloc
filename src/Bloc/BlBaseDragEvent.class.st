"
I am the abstract superclass of the events that elements receive during a drag and drop.
When I take the shared states of a consumed event, I become consumed too, because drag and drop relies on it.

## Variables

### Instance variables

- **gestureSource** (`BlElement`): the element on which the drag started.
"
Class {
	#name : #BlBaseDragEvent,
	#superclass : #BlMouseEvent,
	#instVars : [
		'gestureSource'
	],
	#category : #'Bloc-Events'
}

{ #category : #converting }
BlBaseDragEvent >> asDragEvent [
	^ self
]

{ #category : #copying }
BlBaseDragEvent >> copySharedStatesFrom: anEvent [

	super copySharedStatesFrom: anEvent.
	" Since the management of dnd relies on #isConsumed "
	anEvent isConsumed ifTrue: [ self consume ]
]

{ #category : #accessing }
BlBaseDragEvent >> gestureSource [

	^ gestureSource
]

{ #category : #accessing }
BlBaseDragEvent >> gestureSource: anObject [

	gestureSource := anObject
]

{ #category : #testing }
BlBaseDragEvent >> isBaseDrag [
	^ true
]
