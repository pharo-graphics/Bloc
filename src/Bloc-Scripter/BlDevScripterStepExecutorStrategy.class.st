"
I define how a `BlDevScripterStepExecutor` starts a scenario and plays each step.
"
Class {
	#name : #BlDevScripterStepExecutorStrategy,
	#superclass : #Object,
	#category : #'Bloc-Scripter-Scripter-Executors'
}

{ #category : #execution }
BlDevScripterStepExecutorStrategy >> playStep: aStep executor: anExecutor [
	aStep playOnExecutor: anExecutor
]

{ #category : #execution }
BlDevScripterStepExecutorStrategy >> startOnScripter: aScripter executor: anExecutor [
	aScripter settle.
	aScripter startWithExecutor: anExecutor.
	aScripter settle.
]
