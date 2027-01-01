"
I play a whole scenario and fail if one of its steps was already executed.
"
Class {
	#name : #BlDevScripterStepPlayOnceExecutor,
	#superclass : #BlDevScripterStepExecutor,
	#category : #'Bloc-Scripter-Scripter-Executors'
}

{ #category : #asserting }
BlDevScripterStepPlayOnceExecutor >> assertExecutableStep: aStep [

	self
		assert: [ aStep wasExecuted not ]
		description: [ 'Step can be executed only once' ]
]
