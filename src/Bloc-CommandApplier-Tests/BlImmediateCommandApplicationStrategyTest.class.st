"
I test that `BlImmediateCommandApplicationStrategy` does not wait for a pulse.
"
Class {
	#name : #BlImmediateCommandApplicationStrategyTest,
	#superclass : #BlCommandApplicationStrategyTest,
	#category : #'Bloc-CommandApplier-Tests-Strategies'
}

{ #category : #helpers }
BlImmediateCommandApplicationStrategyTest >> strategyClass [

	^ BlImmediateCommandApplicationStrategy
]

{ #category : #tests }
BlImmediateCommandApplicationStrategyTest >> testCommandIsAppliedAtOnceWhenTheElementIsAttached [

	| appliedAtOnce |
	appliedAtOnce := nil.
	self attachElement.
	space deferAndSettle: [
		strategy addCommand: #first from: self.
		appliedAtOnce := applied asArray ].
	self assert: appliedAtOnce equals: #( first )
]
