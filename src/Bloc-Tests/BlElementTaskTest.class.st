"
Tests for task queuing on BlElement.
"
Class {
	#name : #BlElementTaskTest,
	#superclass : #BlSpaceTestCase,
	#category : #'Bloc-Tests-Basic'
}

{ #category : #tests }
BlElementTaskTest >> testDequeueTaskBeforeAttach [

	| element executed task |
	element := BlElement new.
	executed := false.
	task := BlTaskAction with: [ executed := true ].
	element enqueueTask: task.
	self assert: element hasTaskQueue.
	self assert: task isQueued.

	element dequeueTask: task.
	self assert: task isNew.
	self assert: element taskQueue isEmpty.

	space deferAndSettle: [ space root addChild: element ].
	self deny: executed
]

{ #category : #tests }
BlElementTaskTest >> testEnqueueTaskWhenAttachedDoesNotAllocateElementTaskQueue [

	| element executed |
	element := BlElement new.
	executed := false.
	space deferAndSettle: [ space root addChild: element ].

	element enqueueTask: (BlTaskAction with: [ executed := true ]).
	space settle.
	self assert: executed.
	self deny: element hasTaskQueue
]

{ #category : #tests }
BlElementTaskTest >> testReattachAfterDetachedTaskFlush [

	| parent child count |
	parent := BlElement new.
	child := BlElement new.
	count := 0.
	child enqueueTask: (BlTaskAction with: [ count := count + 1 ]).
	parent addChild: child.
	self assert: child hasTaskQueue.

	space deferAndSettle: [ space root addChild: parent ].
	self assert: count equals: 1.
	self assert: child taskQueue isEmpty.

	space deferAndSettle: [
		parent detachChild: child.
		parent attachChild: child ].
	self assert: count equals: 1
]

{ #category : #tests }
BlElementTaskTest >> testTaskQueueIsInitializedLazily [

	| element |
	element := BlElement new.
	self deny: element hasTaskQueue.

	element dequeueTask: BlTaskAction new.
	self deny: element hasTaskQueue.

	space deferAndSettle: [ space root addChild: element ].
	self deny: element hasTaskQueue.

	self assert: element taskQueue isEmpty.
	self assert: element hasTaskQueue
]
