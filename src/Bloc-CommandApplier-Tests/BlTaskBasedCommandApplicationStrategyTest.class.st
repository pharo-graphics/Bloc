"
I test what is specific to `BlTaskBasedCommandApplicationStrategy`: one task for each command, applied even when the element is removed from its space before the pulse.
"
Class {
	#name : #BlTaskBasedCommandApplicationStrategyTest,
	#superclass : #BlDeferredCommandApplicationStrategyTest,
	#category : #'Bloc-CommandApplier-Tests-Strategies'
}

{ #category : #helpers }
BlTaskBasedCommandApplicationStrategyTest >> strategyClass [

	^ BlTaskBasedCommandApplicationStrategy
]

{ #category : #tests }
BlTaskBasedCommandApplicationStrategyTest >> testCommandIsAppliedWhenTheElementIsDetachedBeforeThePulse [

	self attachElement.
	space deferAndSettle: [
		strategy addCommand: #first from: self.
		element removeFromParent ].
	self assert: applied asArray equals: #( first ).
	self deny: strategy hasPendingCommands
]

{ #category : #tests }
BlTaskBasedCommandApplicationStrategyTest >> testEachWaitingCommandHasItsOwnTask [

	strategy weak: false.
	#( first second third ) do: [ :each | strategy addCommand: each from: self ].
	self assert: element taskQueue size equals: 3
]
