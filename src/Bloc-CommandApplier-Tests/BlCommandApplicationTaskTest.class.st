"
I test `BlCommandApplicationTask` alone, without the strategy that creates it. I am the applier of the commands.
"
Class {
	#name : #BlCommandApplicationTaskTest,
	#superclass : #BlSpaceTestCase,
	#instVars : [
		'applied'
	],
	#category : #'Bloc-CommandApplier-Tests-Tasks'
}

{ #category : #helpers }
BlCommandApplicationTaskTest >> applyCommand: aCommand [
	"I am the applier of the commands of my tests."

	applied add: aCommand
]

{ #category : #helpers }
BlCommandApplicationTaskTest >> queueOf: commands [

	^ commands
		  collect: [ :each |
			  BlEnqueuedCommand new
				  command: each;
				  applier: self;
				  yourself ]
		  as: OrderedCollection
]

{ #category : #running }
BlCommandApplicationTaskTest >> setUp [

	super setUp.
	applied := OrderedCollection new
]

{ #category : #tests }
BlCommandApplicationTaskTest >> testRunEmptiesTheQueueThenEvaluatesTheFinishedAction [

	| element queue appliedWhenFinished |
	appliedWhenFinished := nil.
	element := BlElement new.
	space deferAndSettle: [ space root addChild: element ].
	queue := self queueOf: #( first second ).
	space deferAndSettle: [
		element enqueueTask: (BlCommandApplicationTask new
			 element: element;
			 commandQueue: queue;
			 finishedAction: [ appliedWhenFinished := applied asArray ];
			 yourself) ].
	self assertEmpty: queue.
	self assert: appliedWhenFinished equals: #( first second )
]

{ #category : #tests }
BlCommandApplicationTaskTest >> testRunWithADetachedElementPostponesTheCommands [

	| element queue finished |
	element := BlElement new.
	finished := false.
	queue := self queueOf: #( first ).
	BlCommandApplicationTask new
		element: element;
		commandQueue: queue;
		finishedAction: [ finished := true ];
		run.
	self assertEmpty: applied.
	self assert: finished.
	space deferAndSettle: [ space root addChild: element ].
	self assert: applied asArray equals: #( first ).
	self assertEmpty: queue
]

{ #category : #tests }
BlCommandApplicationTaskTest >> testRunWithoutAnElementKeepsTheCommands [

	| queue |
	queue := self queueOf: #( first ).
	BlCommandApplicationTask new
		commandQueue: queue;
		run.
	self assertEmpty: applied.
	self assert: queue size equals: 1
]
