Class {
	#name : #BlHandlerArrayRegistryTest,
	#superclass : #BlHandlerRegistryTest,
	#category : #'Bloc-UnitedTests-Handler'
}

{ #category : #'instance creation' }
BlHandlerArrayRegistryTest >> newRegistryToTest [

	^ BlHandlerArrayRegistry new
]

{ #category : #'examples - dispatch' }
BlHandlerArrayRegistryTest >> testDispatchInTheOrderOfTheAdditions [

	| registry order |
	registry := self newRegistryToTest.
	order := OrderedCollection new.
	1 to: 30 do: [ :index |
		registry add: (BlEventHandler
			 on: BlClickEvent
			 do: [ order add: index ]) ].
	registry dispatchEvent: BlClickEvent new.

	self assert: order asArray equals: (1 to: 30) asArray
]
