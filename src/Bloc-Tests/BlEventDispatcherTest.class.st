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
