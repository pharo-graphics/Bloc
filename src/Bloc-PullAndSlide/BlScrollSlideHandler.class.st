"
I move all the children of an element when the user turns the mouse wheel. The element itself does not move.

## Variables

### Instance variables

- **targetElement** (`BlElement`): element whose children move, or `nil` to use the element that received the event.
- **sensitivity** (`Number`): factor applied to the movement of the wheel, 0.8 by default.
"
Class {
	#name : #BlScrollSlideHandler,
	#superclass : #BlCustomEventHandler,
	#instVars : [
		'targetElement',
		'sensitivity'
	],
	#category : #'Bloc-PullAndSlide-Handlers'
}

{ #category : #'api - accessing' }
BlScrollSlideHandler >> eventsToHandle [
	^ { BlMouseWheelEvent }
]

{ #category : #initialization }
BlScrollSlideHandler >> initialize [
	super initialize.
	
	sensitivity := 0.8
]

{ #category : #'mouse handlers' }
BlScrollSlideHandler >> mouseWheelEvent: anEvent [

	| aTargetElement |
	anEvent consume.
	
	aTargetElement := targetElement ifNil: [ anEvent currentTarget ].

	aTargetElement children accountedByLayout do: [ :aChild |
		| aHorizontalScrollDelta aVerticalScrollDelta |
		
		aHorizontalScrollDelta := anEvent vector x negated.
		aVerticalScrollDelta := anEvent vector y.
		
		aChild relocate: aChild constraints position + ((aHorizontalScrollDelta @ aVerticalScrollDelta) * self sensitivity) ]
]

{ #category : #accessing }
BlScrollSlideHandler >> sensitivity [
	^ sensitivity
]

{ #category : #accessing }
BlScrollSlideHandler >> sensitivity: anObject [
	sensitivity := anObject
]

{ #category : #accessing }
BlScrollSlideHandler >> targetElement [
	^ targetElement
]

{ #category : #accessing }
BlScrollSlideHandler >> targetElement: anObject [
	targetElement := anObject
]
