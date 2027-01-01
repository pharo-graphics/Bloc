"
I'm a handler registry based on `Array`.
I give an event to the handlers in the order in which they were added.
"
Class {
	#name : #BlHandlerArrayRegistry,
	#superclass : #BlHandlerRegistry,
	#instVars : [
		'handlers'
	],
	#category : #'Bloc-Events-Dispatcher'
}

{ #category : #testing }
BlHandlerArrayRegistry class >> isSupported [
	
	^ true
]

{ #category : #printing }
BlHandlerArrayRegistry class >> label [

	^ 'Custom (Array)'
]

{ #category : #accessing }
BlHandlerArrayRegistry class >> priority [

	^ 1
]

{ #category : #'api - adding / removing' }
BlHandlerArrayRegistry >> add: aHandler [
	"Adds a given event handler to the registry, after the ones that are already there. aHandler must not be nil"

	self assert: [ aHandler isNotNil ] description: [ 'Handler must not be nil!' ].

	handlers := handlers copyWith: aHandler
]

{ #category : #'api - event managing' }
BlHandlerArrayRegistry >> dispatchEvent: anEvent [
	"Dispatch a given event to all registered handlers that are interested in it, in the order of their additions.
	The array is replaced and never modified, so a handler can add or remove handlers"

	self dispatchEvent: anEvent to: handlers startingAt: 1
]

{ #category : #'private - dispatching' }
BlHandlerArrayRegistry >> dispatchEvent: anEvent to: someHandlers startingAt: startIndex [

	startIndex to: someHandlers size do: [ :index |
		| handler |
		handler := someHandlers at: index.
		(handler wantsEvent: anEvent) ifTrue: [
			anEvent prepareForDelivery.
			"An error in a handler does not prevent the next ones from running"
			[ handler handleEvent: anEvent ] ifCurtailed: [ self dispatchEvent: anEvent to: someHandlers startingAt: index + 1 ] ] ]
]

{ #category : #'api - enumerating' }
BlHandlerArrayRegistry >> do: aBlock [
	"Evaluate aBlock with each registered handler as the argument"
	
	handlers do: aBlock
]

{ #category : #'api - accessing' }
BlHandlerArrayRegistry >> handlers [
	"Return an immutable collection of all registered event handlers"
	<return: #Array of: #BlBasicEventHandler>

	^ handlers
]

{ #category : #initialization }
BlHandlerArrayRegistry >> initialize [
	super initialize.

	handlers := Array new
]

{ #category : #'api - enumerating' }
BlHandlerArrayRegistry >> numberOfHandlers [
	"Return amount of registered event handlers"
	<return: #Number>

	^ self handlers size
]

{ #category : #'api - adding / removing' }
BlHandlerArrayRegistry >> remove: aHandler [
	"Remove given event handler from my registry, and not the ones that are only equal to it. aHandler must not be nil"

	self assert: [ aHandler isNotNil ] description: [ 'Handler must not be nil!' ].

	handlers := handlers reject: [ :handler | handler == aHandler ]
]

{ #category : #'api - adding / removing' }
BlHandlerArrayRegistry >> removeAllSuchThat: aBlock [
	"Remove all event handlers for which aBlock returns true.
	Return a collection of removed handlers"
	<return: #SequenceableCollection of: #BlBasicEventHandler>
	| toBeRemoved |

	toBeRemoved := handlers select: aBlock.
	handlers := handlers reject: aBlock.

	^ toBeRemoved
]
