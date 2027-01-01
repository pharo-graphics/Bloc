"
I am the abstract test of the strategies that wait for the next pulse: what `BlQueueBasedCommandApplicationStrategy` and `BlTaskBasedCommandApplicationStrategy` have in common.
The commands are added inside `deferAndSettle:`, so that no pulse happens before I look at what waits.
"
Class {
	#name : #BlDeferredCommandApplicationStrategyTest,
	#superclass : #BlCommandApplicationStrategyTest,
	#category : #'Bloc-CommandApplier-Tests-Strategies'
}

{ #category : #testing }
BlDeferredCommandApplicationStrategyTest class >> isAbstract [

	^ self == BlDeferredCommandApplicationStrategyTest
]

{ #category : #tests }
BlDeferredCommandApplicationStrategyTest >> testCommandAddedByACommandIsApplied [

	| applier |
	applier := MockObject new.
	applier on: #applyCommand: with: #outer verify: [ :command |
		self applyCommand: command.
		strategy addCommand: #inner from: self ].
	self attachElement.
	space deferAndSettle: [ strategy addCommand: #outer from: applier ].
	self assert: applied asArray equals: #( outer inner ).
	self deny: strategy hasPendingCommands
]

{ #category : #tests }
BlDeferredCommandApplicationStrategyTest >> testCommandWaitsForTheNextPulseWhenTheElementIsAttached [

	| appliedAtOnce pendingAtOnce |
	appliedAtOnce := nil.
	pendingAtOnce := false.
	self attachElement.
	space deferAndSettle: [
		strategy addCommand: #first from: self.
		appliedAtOnce := applied asArray.
		pendingAtOnce := strategy hasPendingCommands ].
	self assert: appliedAtOnce equals: #(  ).
	self assert: pendingAtOnce.
	self assert: applied asArray equals: #( first ).
	self deny: strategy hasPendingCommands
]

{ #category : #tests }
BlDeferredCommandApplicationStrategyTest >> testCommandsWaitForTheAttachmentWhenTheStrategyIsNotWeak [

	strategy weak: false.
	#( first second ) do: [ :each | strategy addCommand: each from: self ].
	self assertEmpty: applied.
	self assert: strategy hasPendingCommands.
	self attachElement.
	self assert: applied asArray equals: #( first second ).
	self deny: strategy hasPendingCommands
]
