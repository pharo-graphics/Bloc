"
I am the task queue of a space. When a task is queued again after its execution, I notify the task and request a new pulse.

## Variables

### Instance variables

- **space** (`BlSpace`): the space that runs my tasks.
"
Class {
	#name : #BlSpaceTaskQueue,
	#superclass : #BlTaskQueue,
	#instVars : [
		'space'
	],
	#category : #'Bloc-Space - Tasks'
}

{ #category : #'instance creation' }
BlSpaceTaskQueue class >> space: aBlSpace [

	^ self basicNew
		  initializeWith: aBlSpace;
		  yourself
]

{ #category : #initialization }
BlSpaceTaskQueue >> initializeWith: aBlSpace [

	self initialize.

	space := aBlSpace
]

{ #category : #private }
BlSpaceTaskQueue >> requeue: aBlTask [

	super requeue: aBlTask.
	aBlTask onEnqueued: space.
	space requestPulse
]
