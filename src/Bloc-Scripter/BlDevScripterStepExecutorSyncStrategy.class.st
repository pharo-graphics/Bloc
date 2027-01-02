"
I play a whole scenario with the asynchronous features of Bloc disabled (`BlUseAsyncFeatures`).
"
Class {
	#name : #BlDevScripterStepExecutorSyncStrategy,
	#superclass : #BlDevScripterStepExecutorStrategy,
	#category : #'Bloc-Scripter-Scripter-Executors'
}

{ #category : #execution }
BlDevScripterStepExecutorSyncStrategy >> startOnScripter: aScripter executor: anExecutor [
	BlUseAsyncFeatures disableDuring: [ 
		super startOnScripter: aScripter executor: anExecutor ]
]
