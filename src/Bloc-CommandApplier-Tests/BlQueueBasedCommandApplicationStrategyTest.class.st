"
I test what is specific to `BlQueueBasedCommandApplicationStrategy`: one task for all the commands, which wait for the next attachment when the element is removed from its space before the pulse.
"
Class {
	#name : #BlQueueBasedCommandApplicationStrategyTest,
	#superclass : #BlDeferredCommandApplicationStrategyTest,
	#category : #'Bloc-CommandApplier-Tests-Strategies'
}

{ #category : #helpers }
BlQueueBasedCommandApplicationStrategyTest >> strategyClass [

	^ BlQueueBasedCommandApplicationStrategy
]

{ #category : #tests }
BlQueueBasedCommandApplicationStrategyTest >> testCommandsWaitForTheNextAttachmentWhenTheElementIsDetachedBeforeThePulse [

	self attachElement.
	space deferAndSettle: [
		strategy addCommand: #first from: self.
		element removeFromParent ].
	self assertEmpty: applied.
	self assert: strategy hasPendingCommands.
	self attachElement.
	self assert: applied asArray equals: #( first ).
	self deny: strategy hasPendingCommands
]

{ #category : #tests }
BlQueueBasedCommandApplicationStrategyTest >> testWaitingCommandsShareOneTask [

	strategy weak: false.
	#( first second third ) do: [ :each | strategy addCommand: each from: self ].
	self assert: element taskQueue size equals: 1
]
