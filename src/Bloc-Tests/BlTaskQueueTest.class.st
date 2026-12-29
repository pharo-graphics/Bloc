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

	| queue started resume done runner enqueuer |
	queue := BlTaskQueue new.
	started := Semaphore new.
	resume := Semaphore new.
	done := Semaphore new.
	queue enqueue: (BlTaskAction with: [
		started signal.
		resume wait ]).
	runner := [ queue runOn: nil ] fork.
	[
		self deny: (started waitTimeoutMilliseconds: 1000).

		enqueuer := [
			queue enqueue: BlTaskAction new.
			done signal ] fork.
		[ self deny: (done waitTimeoutMilliseconds: 1000) ]
			ensure: [ enqueuer terminate ] ]
		ensure: [
			resume signal.
			runner terminate ]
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
