"
I decide if an element accepts the dragged items, and I tell the element about them. I am created by `BlDropHandler>>#createDropDelegate`.
During the drag I dispatch a `BlItemsDraggedEvent` to the drop target. On a drop, I send a `BlAboutToBeDroppedEvent` to the source element of each accepted item and a `BlItemsDroppedEvent` to the drop target, and I answer the rejected items.

## Variables

### Instance variables

- **acceptConditions** (`Collection of BlockClosure`): the conditions that an item must all satisfy, evaluated with the `BlDragItem` and the drop target.
"
Class {
	#name : #BlDropDelegate,
	#superclass : #Object,
	#instVars : [
		'acceptConditions'
	],
	#category : #'Bloc-DragNDrop-core'
}

{ #category : #accessing }
BlDropDelegate >> acceptConditions [

	^ acceptConditions
]

{ #category : #accessing }
BlDropDelegate >> acceptConditions: aCollectionOfBlockClosures [

	acceptConditions := aCollectionOfBlockClosures
]

{ #category : #'drag and drop' }
BlDropDelegate >> dragged: aDragContainerElement items: aCollectionOfDragItems at: aPosition offset: anOffset in: anElement [

	| doesAccept |
	doesAccept := aCollectionOfDragItems anySatisfy: [ :eachDragItem |self shouldAccept: eachDragItem in: anElement ].
	doesAccept ifFalse: [ ^ self ].
	
	anElement dispatchEvent: (BlItemsDraggedEvent new
			 dragContainer: aDragContainerElement;
			 items: aCollectionOfDragItems;
			 position: (anElement globalPointToLocal: aPosition);
			 offset: anOffset)
]

{ #category : #'drag and drop' }
BlDropDelegate >> drop: aCollectionOfDragItems at: aPosition in: anElement [

	| rejectedItems acceptedItems |
	rejectedItems := OrderedCollection new.
	acceptedItems := OrderedCollection new.

	aCollectionOfDragItems do: [ :eachDragItem |
		(self shouldAccept: eachDragItem in: anElement)
			ifTrue: [ acceptedItems add: eachDragItem ]
			ifFalse: [ rejectedItems add: eachDragItem ] ].

	acceptedItems do: [ :eachDragItem |
		eachDragItem sourceElement dispatchEvent:
			(BlAboutToBeDroppedEvent new dropTarget: anElement) ].

	"didn't include element state in my code picking"
	"acceptedItems do: [ :each |
		each sourceElement states
			removeState: BlElementDraggingState uniqueInstance ]."

	anElement dispatchEvent: (BlItemsDroppedEvent new
			 items: acceptedItems;
			 position: (anElement globalPointToLocal: aPosition)).

	^ rejectedItems asArray
]

{ #category : #'drag and drop' }
BlDropDelegate >> enter: aCollectionOfDragItems at: aPosition in: anElement [

	<ignoreChanelCleaners: #( #ChanelUnreadTemporaryCleaner )>
	| doesAccept |
	doesAccept := aCollectionOfDragItems anySatisfy: [ :eachDragItem | self shouldAccept: eachDragItem in: anElement ]
]

{ #category : #asserting }
BlDropDelegate >> shouldAccept: aDragItem in: anElement [

	^ acceptConditions allSatisfy: [ :eachCondition | eachCondition cull: aDragItem cull: anElement ]
]
