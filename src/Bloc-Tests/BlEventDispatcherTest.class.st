"
I have been automatically converted and probably manually tweaked from BlEventDispatcherExamples. Pay attention there is an important design decision in such tests. First to let GT people execute them, the tests and helpers are tagged with <gtExample> do not remove them, let also the <label:...>.
	Finally and more important such tests should not use setup because every method should be in capacity of returning a fully working object called an example :)
"
Class {
	#name : #BlEventDispatcherTest,
	#superclass : #TestCase,
	#category : #'Bloc-Tests-Events'
}

{ #category : #tests }
BlEventDispatcherTest >> newDirectDispatcher [

	^ BlDirectEventDispatcher on: BlElement new
]

{ #category : #tests }
BlEventDispatcherTest >> newShortcutDo: aBlock [

	^ BlShortcutWithAction new
		  combination: (BlMockedKeyCombination new shouldMatch: true);
		  action: aBlock;
		  yourself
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

{ #category : #tests }
BlEventDispatcherTest >> testShortcutEventIsNotWantedWithoutShortcut [

	| aDispatcher aShortcut |
	aDispatcher := self newDirectDispatcher.
	self deny: (aDispatcher wantsEvent: BlShortcutEvent new).

	aShortcut := self newShortcutDo: [  ].
	aDispatcher addShortcut: aShortcut.
	aDispatcher removeShortcut: aShortcut.
	self deny: (aDispatcher wantsEvent: BlShortcutEvent new)
]

{ #category : #tests }
BlEventDispatcherTest >> testShortcutEventIsWantedWithShortcut [

	| aDispatcher |
	aDispatcher := self newDirectDispatcher.
	aDispatcher addShortcut: (self newShortcutDo: [  ]).

	self assert: (aDispatcher wantsEvent: BlShortcutEvent new).
	self deny: (aDispatcher wantsEvent: BlMouseDownEvent primary)
]

{ #category : #tests }
BlEventDispatcherTest >> testShortcutRunsOnceWhenEventIsDispatched [

	| anElement runs |
	runs := 0.
	anElement := BlElement new.
	anElement addShortcut: (self newShortcutDo: [ runs := runs + 1 ]).

	anElement dispatchEvent: BlShortcutEvent new.
	self assert: runs equals: 1.

	"The dispatcher also wants the event because of this handler"
	anElement addEventHandlerOn: BlShortcutEvent do: [  ].
	anElement dispatchEvent: BlShortcutEvent new.
	self assert: runs equals: 2
]
