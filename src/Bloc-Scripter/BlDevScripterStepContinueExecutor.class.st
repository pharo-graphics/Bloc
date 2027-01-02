"
I skip the steps that were already executed, to continue a scenario to which steps were added.
"
Class {
	#name : #BlDevScripterStepContinueExecutor,
	#superclass : #BlDevScripterStepExecutor,
	#category : #'Bloc-Scripter-Scripter-Executors'
}

{ #category : #testing }
BlDevScripterStepContinueExecutor >> canBeExecuted: aStep [

	^ aStep wasExecuted not
]
