"
I have been automatically converted and probably manually tweaked from BlEventDispatcherExamples.
"
Class {
	#name : #BlEventDispatcherTest,
	#superclass : #TestCase,
	#category : #'Bloc-Tests-Events'
}

{ #category : #helpers }
BlEventDispatcherTest >> newDirectDispatcher [

	^ BlDirectEventDispatcher on: BlElement new
]

{ #category : #tests }
BlEventDispatcherTest >> testFilteredEventIsNotHandled [
	"Test with filter added before the handler"

	| aDispatcher wasHandled |
	wasHandled := false.

	aDispatcher := self newDirectDispatcher.
	aDispatcher
		addEventFilter: (BlEventFilter on: BlMouseDownEvent);
		addEventHandler: (BlEventHandler
			 on: BlMouseDownEvent
			 do: [ wasHandled := true ]).

	aDispatcher dispatchEvent: BlMouseDownEvent primary.

	self deny: wasHandled
]

{ #category : #tests }
BlEventDispatcherTest >> testFilteredEventIsNotHandled2 [
	"Test with filter added after the handler"

	| aDispatcher wasHandled |
	wasHandled := false.

	aDispatcher := self newDirectDispatcher.
	aDispatcher
		addEventHandler: (BlEventHandler
			 on: BlMouseDownEvent
			 do: [ wasHandled := true ]);
		addEventFilter: (BlEventFilter on: BlMouseDownEvent).

	aDispatcher dispatchEvent: BlMouseDownEvent primary.

	self deny: wasHandled
]

{ #category : #tests }
BlEventDispatcherTest >> testHandlersRunInTheOrderOfTheirAdditions [

	| element order |
	element := BlElement new.
	order := OrderedCollection new.
	1 to: 10 do: [ :index | element addEventHandlerOn: BlClickEvent do: [ order add: index ] ].
	element dispatchEvent: BlClickEvent new.

	self assert: order asArray equals: (1 to: 10) asArray
]

{ #category : #tests }
BlEventDispatcherTest >> testNonFilteredEventIsHandled [

	| aDispatcher wasHandled |
	wasHandled := false.

	aDispatcher := self newDirectDispatcher.
	aDispatcher
		addEventFilter: (BlEventFilter on: BlMouseDownEvent);
		addEventHandler: (BlEventHandler
			 on: BlMouseUpEvent
			 do: [ wasHandled := true ]).

	aDispatcher dispatchEvent: BlMouseUpEvent primary.
	
	self assert: wasHandled
]
