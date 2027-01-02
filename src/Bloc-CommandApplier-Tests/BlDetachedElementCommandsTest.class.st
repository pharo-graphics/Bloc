"
I test that `BlQueueBasedCommandApplicationStrategy` loses no command when its element is detached before the pulse, several times in a row. The second time, the commands stayed in the queue after the element was attached again.
"
Class {
	#name : #BlDetachedElementCommandsTest,
	#superclass : #BlSpaceTestCase,
	#instVars : [
		'element',
		'strategy',
		'applied'
	],
	#category : #'Bloc-CommandApplier-Tests-Strategies'
}

{ #category : #helpers }
BlDetachedElementCommandsTest >> addCommandThenDetach: aCommand [
	"Detach the element before the pulse that would apply aCommand, attach it again, and leave it detached."

	space deferAndSettle: [ space root addChild: element ].
	space deferAndSettle: [
		strategy addCommand: aCommand from: self.
		element removeFromParent ].
	space deferAndSettle: [ space root addChild: element ].
	space deferAndSettle: [ element removeFromParent ]
]

{ #category : #helpers }
BlDetachedElementCommandsTest >> applyCommand: aCommand [
	"I am the applier of the commands of my tests."

	applied add: aCommand
]

{ #category : #running }
BlDetachedElementCommandsTest >> setUp [

	super setUp.
	applied := OrderedCollection new.
	element := BlElement new.
	strategy := BlQueueBasedCommandApplicationStrategy new.
	strategy element: element
]

{ #category : #tests }
BlDetachedElementCommandsTest >> testCommandsAreAppliedEachTimeTheElementIsAttachedAgain [

	self addCommandThenDetach: #first.
	self addCommandThenDetach: #second.
	self addCommandThenDetach: #third.
	self assert: applied asArray equals: #( first second third ).
	self deny: strategy hasPendingCommands
]

{ #category : #tests }
BlDetachedElementCommandsTest >> testCommandsAreAppliedOnceWhenTheElementIsDetachedForSeveralPulses [

	space deferAndSettle: [ space root addChild: element ].
	space deferAndSettle: [
		strategy addCommand: #first from: self.
		strategy addCommand: #second from: self.
		element removeFromParent ].
	space settle.
	self assertEmpty: applied.
	space deferAndSettle: [ space root addChild: element ].
	self assert: applied asArray equals: #( first second )
]
