Class {
	#name : #BlCommandApplicationTask,
	#superclass : #BlTask,
	#instVars : [
		'commandQueue',
		'finishedAction',
		'element',
		'postponedRequestTask'
	],
	#category : #'Bloc-CommandApplier'
}

{ #category : #'api - running' }
BlCommandApplicationTask >> applyAll [

	element ifNil: [ ^ self ].
	self canApplyCommands ifFalse: [
		postponedRequestTask ifNotNil: [ ^ self ].
		postponedRequestTask := BlTaskAction new.
		postponedRequestTask action: [
			"Forget the task, so that the commands can be postponed again the next time the element is detached"
			postponedRequestTask := nil.
			self privateApplyAll ].
		element enqueueTask: postponedRequestTask.
		^ self ].

	self privateApplyAll
]

{ #category : #'api - running' }
BlCommandApplicationTask >> canApplyCommands [
	
	^ element isNotNil and: [ element isAttachedToSceneGraph ]
]

{ #category : #initialization }
BlCommandApplicationTask >> commandQueue: aQueue [
	
	commandQueue := aQueue
]

{ #category : #accessing }
BlCommandApplicationTask >> element: anElement [

	element := anElement
]

{ #category : #accessing }
BlCommandApplicationTask >> finishedAction: aValuable [

	finishedAction := aValuable
]

{ #category : #'api - running' }
BlCommandApplicationTask >> privateApplyAll [

	| nextInQueue |
	[ commandQueue isEmpty ] whileFalse: [
		nextInQueue := commandQueue removeFirst.
		nextInQueue applier applyCommand: nextInQueue command]
]

{ #category : #'api - running' }
BlCommandApplicationTask >> run [

	self applyAll.
	finishedAction value.
]
