"
I add a screenshot of the space to each step before it is played.
"
Class {
	#name : #BlDevScripterStepExecutorScreenshotActivity,
	#superclass : #BlDevScripterStepExecutorStepActivity,
	#category : #'Bloc-Scripter-Scripter-Executors'
}

{ #category : #execution }
BlDevScripterStepExecutorScreenshotActivity >> executePrePlayOnStep: aStep executor: anExecutor [

	| aForm |
	aForm := anExecutor scripter space root asForm.
	aStep addScreenshotForm: aForm
]
