"
I am a delayed task that evaluates an action once its delay is over.

## Variables

### Instance variables

- **action** (`BlockClosure`): the valuable to evaluate. A block can take me as argument.
"
Class {
	#name : #BlDelayedTaskAction,
	#superclass : #BlDelayedTask,
	#instVars : [
		'action'
	],
	#category : #'Bloc-Space - Tasks'
}

{ #category : #accessing }
BlDelayedTaskAction >> action [
	^ action
]

{ #category : #accessing }
BlDelayedTaskAction >> action: aBlock [
	action := aBlock
]

{ #category : #initialization }
BlDelayedTaskAction >> initialize [
	super initialize.
	
	action := [ :optionalThisTask | ]
]

{ #category : #'api - running' }
BlDelayedTaskAction >> onRun [
	self action isClosure
		ifTrue: [ self action cull: self ]
		ifFalse: [ self action value ]
]
