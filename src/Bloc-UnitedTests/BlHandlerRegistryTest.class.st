"
I contain examples of event handler registry with Announcer as its backend

"
Class {
	#name : #BlHandlerRegistryTest,
	#superclass : #TestCase,
	#category : #'Bloc-UnitedTests-Handler'
}

{ #category : #testing }
BlHandlerRegistryTest class >> isAbstract [

	^ self == BlHandlerRegistryTest
]

{ #category : #'instance creation' }
BlHandlerRegistryTest >> newRegistryToTest [

	^ self subclassResponsibility
]

{ #category : #'examples - add' }
BlHandlerRegistryTest >> testAddMouseDown [
	
	| aRegistry |
	aRegistry := self newRegistryToTest.

	self assert: aRegistry numberOfHandlers equals: 0.

	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).

	self assert: aRegistry numberOfHandlers equals: 1
]

{ #category : #'examples - add' }
BlHandlerRegistryTest >> testAddMouseDownAndMouseUp [
	
	| aRegistry |
	aRegistry := self newRegistryToTest.
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseUpEvent).

	self assert: aRegistry numberOfHandlers equals: 2
]

{ #category : #'examples - add' }
BlHandlerRegistryTest >> testAddMouseDownTwice [
		
	| aRegistry |
	aRegistry := self newRegistryToTest.
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).

	self assert: aRegistry numberOfHandlers equals: 2
]

{ #category : #'examples - add' }
BlHandlerRegistryTest >> testAddMouseDownTwiceAndMouseUp [
	
	| aRegistry |
	aRegistry := self newRegistryToTest.
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseUpEvent).

	self assert: aRegistry numberOfHandlers equals: 3
]

{ #category : #'examples - add' }
BlHandlerRegistryTest >> testAddTwoEqualHandlers [

	| registry action first second |
	registry := self newRegistryToTest.
	action := [ ].
	first := BlEventHandler
		         on: BlClickEvent
		         do: action.
	second := BlEventHandler
		          on: BlClickEvent
		          do: action.
	registry add: first.
	registry add: second.
	self assert: registry numberOfHandlers equals: 2.

	registry remove: first.
	self assert: registry numberOfHandlers equals: 1.
	self assert: registry handlers first identicalTo: second
]

{ #category : #'examples - dispatch' }
BlHandlerRegistryTest >> testDispatchToAHandlerRemovedByAnotherOne [

	| registry removed isRemovedHandlerRun |
	registry := self newRegistryToTest.
	isRemovedHandlerRun := false.
	removed := BlEventHandler
		           on: BlClickEvent
		           do: [ isRemovedHandlerRun := true ].
	registry add: (BlEventHandler
		 on: BlClickEvent
		 do: [ registry remove: removed ]).
	registry add: removed.
	registry dispatchEvent: BlClickEvent new.

	self assert: isRemovedHandlerRun
]

{ #category : #'examples - dispatch' }
BlHandlerRegistryTest >> testDispatchToTheOtherHandlersAfterAnError [

	| registry isSecondHandlerRun |
	registry := self newRegistryToTest.
	isSecondHandlerRun := false.
	registry add: (BlEventHandler
		 on: BlClickEvent
		 do: [ self error: 'An error in a handler' ]).
	registry add: (BlEventHandler
		 on: BlClickEvent
		 do: [ isSecondHandlerRun := true ]).
	self should: [ registry dispatchEvent: BlClickEvent new ] raise: Error.

	self assert: isSecondHandlerRun
]

{ #category : #'examples - remove' }
BlHandlerRegistryTest >> testRemoveAHandlerThatIsNotRegistered [

	| registry handler |
	registry := self newRegistryToTest.
	handler := BlEventHandler
		           on: BlClickEvent
		           do: [ ].
	registry add: handler.
	registry remove: handler.
	registry remove: handler.

	self assert: registry isEmpty
]

{ #category : #'examples - remove' }
BlHandlerRegistryTest >> testRemoveAllMouseDownFromTwice [
	
	| aRegistry |
	aRegistry := self newRegistryToTest.
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).

	aRegistry removeAllSuchThat: [ :aHandler |
		(aHandler isKindOf: BlEventHandler) and: [
			aHandler eventClass = BlMouseDownEvent ] ].

	self assert: aRegistry numberOfHandlers equals: 0
]

{ #category : #'examples - remove' }
BlHandlerRegistryTest >> testRemoveAllMouseDownFromTwiceLeaveUp [
	
	| aRegistry |
	aRegistry := self newRegistryToTest.
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseUpEvent).

	aRegistry removeAllSuchThat: [ :aHandler |
		(aHandler isKindOf: BlEventHandler) and: [
			aHandler eventClass = BlMouseDownEvent ] ].

	self assert: aRegistry numberOfHandlers equals: 1
]

{ #category : #'examples - remove' }
BlHandlerRegistryTest >> testRemoveMouseDownLeaveEmpty [

	| aRegistry |
	aRegistry := self newRegistryToTest.
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseUpEvent).

	aRegistry remove:
		(aRegistry handlers detect: [ :aHandler |
			aHandler eventClass = BlMouseUpEvent]).
	aRegistry remove:
		(aRegistry handlers detect: [ :aHandler |
			aHandler eventClass = BlMouseDownEvent ]).

	self assert: aRegistry numberOfHandlers equals: 0
]

{ #category : #'examples - remove' }
BlHandlerRegistryTest >> testRemoveMouseUpLeaveMouseDown [
	
	| aRegistry |
	aRegistry := self newRegistryToTest.
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseDownEvent).
	aRegistry add: (BlExampleLoggingEventHandler on: BlMouseUpEvent).

	aRegistry remove: (aRegistry handlers detect: [ :aHandler | aHandler eventClass = BlMouseUpEvent]).

	self assert: aRegistry numberOfHandlers equals: 1
]
