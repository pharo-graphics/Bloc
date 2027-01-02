"
I am the abstract test of the strategies of `Bloc-CommandApplier`: I check what they all must do. My subclasses give the strategy to test.
I am the applier of the commands, and keep in `applied` the ones I received. The commands are symbols.
"
Class {
	#name : #BlCommandApplicationStrategyTest,
	#superclass : #BlSpaceTestCase,
	#instVars : [
		'element',
		'strategy',
		'applied'
	],
	#category : #'Bloc-CommandApplier-Tests-Strategies'
}

{ #category : #testing }
BlCommandApplicationStrategyTest class >> isAbstract [

	^ self == BlCommandApplicationStrategyTest
]

{ #category : #helpers }
BlCommandApplicationStrategyTest >> applyCommand: aCommand [
	"I am the applier of the commands of my tests."

	applied add: aCommand
]

{ #category : #helpers }
BlCommandApplicationStrategyTest >> attachElement [

	space deferAndSettle: [ space root addChild: element ]
]

{ #category : #running }
BlCommandApplicationStrategyTest >> setUp [

	super setUp.
	applied := OrderedCollection new.
	element := BlElement new.
	strategy := self strategyClass new.
	strategy element: element
]

{ #category : #helpers }
BlCommandApplicationStrategyTest >> strategyClass [

	^ self subclassResponsibility
]

{ #category : #tests }
BlCommandApplicationStrategyTest >> testCommandIsAppliedAtOnceWhenTheElementIsDetached [

	strategy addCommand: #first from: self.
	self assert: applied asArray equals: #( first ).
	self deny: strategy hasPendingCommands
]

{ #category : #tests }
BlCommandApplicationStrategyTest >> testCommandsAddedInSeveralPulsesAreAllApplied [

	self attachElement.
	space deferAndSettle: [ strategy addCommand: #first from: self ].
	space deferAndSettle: [ strategy addCommand: #second from: self ].
	self assert: applied asArray equals: #( first second )
]

{ #category : #tests }
BlCommandApplicationStrategyTest >> testCommandsAreAppliedOnceInTheOrderTheyWereAdded [

	self attachElement.
	space deferAndSettle: [ #( first second third ) do: [ :each | strategy addCommand: each from: self ] ].
	self assert: applied asArray equals: #( first second third ).
	self deny: strategy hasPendingCommands
]

{ #category : #tests }
BlCommandApplicationStrategyTest >> testEachCommandIsAppliedByItsApplier [

	| otherApplier |
	otherApplier := MockObject new.
	otherApplier on: #applyCommand: with: #second respond: nil.
	self attachElement.
	space deferAndSettle: [
		strategy addCommand: #first from: self.
		strategy addCommand: #second from: otherApplier ].
	self assert: applied asArray equals: #( first ).
	self verify: otherApplier
]
