"
I move all the children of an element when the user drags it. The element itself does not move, unlike with `BlPullHandler`.
I keep the start position of each child in its user data.

## Variables

### Instance variables

- **dragStartPosition** (`Point`): position of the mouse in the space when the drag started.
- **targetElement** (`BlElement`): element whose children move, or `nil` to use the element that received the event.
"
Class {
	#name : #BlSlideHandler,
	#superclass : #BlEventListener,
	#instVars : [
		'dragStartPosition',
		'targetElement'
	],
	#category : #'Bloc-PullAndSlide-Handlers'
}

{ #category : #'dnd handlers' }
BlSlideHandler >> dragEvent: anEvent [

	| aStartPosition aCurrentPosition aDelta aTargetElement |
	anEvent consume.
	aTargetElement := targetElement ifNil: [ anEvent currentTarget ].

	aStartPosition := aTargetElement globalPointToChildren: dragStartPosition.
	aCurrentPosition := aTargetElement globalPointToChildren: anEvent position.

	aDelta := (aCurrentPosition - aStartPosition) rounded.

	aTargetElement children accountedByLayout do: [ :aChild |
		| aChildStartPosition |

		aChildStartPosition := aChild userData
			at: #slideHandlerStartPosition
			ifAbsentPut: [ aChild constraints position ].
		
		aChild relocate: aChildStartPosition + aDelta ]
]

{ #category : #'dnd handlers' }
BlSlideHandler >> dragStartEvent: anEvent [

	anEvent consume.

	"drag start position in space"
	dragStartPosition := anEvent position.
	
	(targetElement ifNil: [ anEvent currentTarget ]) children accountedByLayout
		do: [ :aChild |
			aChild userData
				at: #slideHandlerStartPosition
				put: aChild constraints position ]
]

{ #category : #accessing }
BlSlideHandler >> targetElement [
	^ targetElement
]

{ #category : #accessing }
BlSlideHandler >> targetElement: anObject [
	targetElement := anObject
]
