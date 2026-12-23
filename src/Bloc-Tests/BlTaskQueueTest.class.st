"
Tests for BlTaskQueue.
"
Class {
	#name : #BlTaskQueueTest,
	#superclass : #TestCase,
	#category : #'Bloc-Tests-Basic'
}

{ #category : #tests }
BlTaskQueueTest >> testEnqueueWhileATaskIsWaiting [
	"The queue must stay usable by the other processes while a task waits, for example in a debugger."

	| queue resume runner enqueuer isEnqueued |
	queue := BlTaskQueue new.
	resume := Semaphore new.
	isEnqueued := false.
	queue enqueue: (BlTaskAction with: [ resume wait ]).
	runner := [ queue runOn: nil ] fork.
	enqueuer := [
		            queue enqueue: BlTaskAction new.
		            isEnqueued := true ] fork.
	[
		(Delay forMilliseconds: 50) wait.
		self assert: isEnqueued ] ensure: [
			resume signal.
			runner terminate.
			enqueuer terminate ]
]

{ #category : #tests }
BlTaskQueueTest >> testIsEmptyAfterEnqueueAndDequeue [

	| queue task |
	queue := BlTaskQueue new.
	task := BlTaskAction new.
	queue enqueue: task.
	self deny: queue isEmpty.
	self assert: queue size equals: 1.

	queue dequeue: task.
	self assert: task isNew.
	self assert: queue isEmpty.
	self assert: queue size equals: 0
]

{ #category : #tests }
BlTaskQueueTest >> testIsEmptyAfterFlush [

	| queue task flushed |
	queue := BlTaskQueue new.
	task := BlTaskAction new.
	queue enqueue: task.
	self deny: queue isEmpty.

	flushed := queue flush.
	self assert: flushed size equals: 1.
	self assert: flushed first equals: task.
	self assert: queue isEmpty.
	self assert: queue size equals: 0
]

{ #category : #tests }
BlTaskQueueTest >> testIsEmptyAfterRunOn [

	| queue executed task |
	queue := BlTaskQueue new.
	executed := false.
	task := BlTaskAction with: [ executed := true ].
	queue enqueue: task.
	self deny: queue isEmpty.

	queue runOn: nil.
	self assert: executed.
	self assert: task isComplete.
	self assert: queue isEmpty.
	self assert: queue size equals: 0
]

{ #category : #tests }
BlTaskQueueTest >> testIsEmptyOnFreshQueue [

	| queue |
	queue := BlTaskQueue new.
	self assert: queue isEmpty.
	self assert: queue size equals: 0.
	self assert: queue tasks isEmpty
]
