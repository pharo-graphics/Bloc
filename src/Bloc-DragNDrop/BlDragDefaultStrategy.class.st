"
I am a strategy of `BlDragDelegateNew` that decides where the dragged elements go. I let them follow the mouse freely. My subclasses restrict the move to one axis.
I am part of the prototype of a new drag handler, `BlDragHandlerNew`, where the strategy can change during the execution.

## Variables

### Class instance variables

- **uniqueInstance** (`BlDragDefaultStrategy`): the instance shared by all users of the class, created on first use.
"
Class {
	#name : #BlDragDefaultStrategy,
	#superclass : #Object,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-DragNDrop-core - experiment'
}

{ #category : #accessing }
BlDragDefaultStrategy class >> uniqueInstance [  

	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #'drag and drop' }
BlDragDefaultStrategy >> drag: aDraggedContainer to: aPoint withOffset: offset [ 

	aDraggedContainer position: aPoint - offset 
]

{ #category : #'drag and drop' }
BlDragDefaultStrategy >> drop: aPreviewElement at: aPoint [ 

	aPreviewElement position: aPoint
]
