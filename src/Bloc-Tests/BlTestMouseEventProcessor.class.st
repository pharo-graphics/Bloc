"
I am a `BlMouseProcessor` that remembers the events it has to dispatch.
Unlike `BlTestFocusProcessor`, I only record the events given to `#dispatchEvent:target:` and do not send them to their target.

## Variables
### Instance variables
- **firedEvents** (`LinkedList` of `BlEvent`): the events seen so far, in order.
"
Class {
	#name : #BlTestMouseEventProcessor,
	#superclass : #BlMouseProcessor,
	#instVars : [
		'firedEvents'
	],
	#category : #'Bloc-Tests-Universe'
}

{ #category : #'as yet unclassified' }
BlTestMouseEventProcessor >> dispatchEvent: anEvent target: aTarget [

	firedEvents add: anEvent
]

{ #category : #'as yet unclassified' }
BlTestMouseEventProcessor >> fireEvent: anEvent [

	firedEvents add: anEvent.

	^ super fireEvent: anEvent
]

{ #category : #accessing }
BlTestMouseEventProcessor >> firedEvents [

	^ firedEvents
]

{ #category : #initialization }
BlTestMouseEventProcessor >> initialize [

	super initialize.
	firedEvents := LinkedList new
]
