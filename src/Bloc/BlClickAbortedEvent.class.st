"
I am sent to the element that received the mouse down when the mouse up happens on another element, so there is no click.
I let this element decide if it is a click anyway.
I am a copy of the mouse down event.

## Variables

### Instance variables

- **processor** (`BlMouseProcessor`): the mouse processor that created me.
- **upEvent** (`BlMouseUpEvent`): the mouse up that aborted the click.
"
Class {
	#name : #BlClickAbortedEvent,
	#superclass : #BlMouseEvent,
	#instVars : [
		'processor',
		'upEvent'
	],
	#category : #'Bloc-Events'
}

{ #category : #accessing }
BlClickAbortedEvent >> processor [

	^ processor
]

{ #category : #accessing }
BlClickAbortedEvent >> processor: aMouseProcessor [

	processor := aMouseProcessor
]

{ #category : #sending }
BlClickAbortedEvent >> sendTo: anObject [
	anObject clickAbortedEvent: self
]

{ #category : #accessing }
BlClickAbortedEvent >> upEvent [

	^ upEvent
]

{ #category : #accessing }
BlClickAbortedEvent >> upEvent: aMouseUpEvent [

	upEvent := aMouseUpEvent
]
