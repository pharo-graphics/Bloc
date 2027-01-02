"
I am the strategy that keeps the waiting commands in a queue, and applies them all in the next pulse with a single `BlCommandApplicationTask`.

## Examples

```
BlQueueBasedCommandApplicationStrategy instanceDefault
```

## Design Rationale

- Many commands may be added between two pulses. One task applies them all, and is reused for the next ones.
- The commands belong to the queue and not to the task. So when the element is removed from its space before the pulse, they wait for its next attachment.

## Usage

1. `addCommand:from:` wraps the command and its applier in a `BlEnqueuedCommand`, adds it to the queue, and enqueues my task in the element unless it is already there.
2. The task empties the queue, then tells me that I can enqueue it again.

A subclass can use another task by redefining `newCommandApplicationTask`. See `BlCommandApplicationStrategy` for the rest.

## Implementation Notes

- A task can be enqueued only when it is new. This is why `postApplicationTask` sends `setNew` to a task that was already run.
- `element:` creates the queue and the task, so sending it again forgets the waiting commands.
"
Class {
	#name : #BlQueueBasedCommandApplicationStrategy,
	#superclass : #BlCommandApplicationStrategy,
	#instVars : [
		'commandQueue',
		'applicationTask',
		'queued',
		'weak'
	],
	#category : #'Bloc-CommandApplier-Strategies'
}

{ #category : #accessing }
BlQueueBasedCommandApplicationStrategy >> addCommand: aCommand from: aCommandApplier [

	weak ifTrue: [
		element isAttachedToSceneGraph ifFalse: [
			aCommandApplier applyCommand: aCommand.
			^ self ] ].

	commandQueue add: (BlEnqueuedCommand new
			 command: aCommand;
			 applier: aCommandApplier;
			 yourself).
	self postApplicationTask
]

{ #category : #accessing }
BlQueueBasedCommandApplicationStrategy >> element: anElement [

	super element: anElement.
	commandQueue := OrderedCollection new.
	applicationTask := self newCommandApplicationTask
		                   element: anElement;
		                   commandQueue: commandQueue;
		                   finishedAction: [ queued := false ];
		                   yourself.
	queued := false
]

{ #category : #testing }
BlQueueBasedCommandApplicationStrategy >> hasPendingCommands [

	^ commandQueue isNotEmpty
]

{ #category : #initialization }
BlQueueBasedCommandApplicationStrategy >> initialize [ 

	super initialize.
	weak := true
]

{ #category : #accessing }
BlQueueBasedCommandApplicationStrategy >> newCommandApplicationTask [ 

	^ BlCommandApplicationTask new
]

{ #category : #'event handling' }
BlQueueBasedCommandApplicationStrategy >> postApplicationTask [
	"Post children update runnable to consume update operations"
	queued ifTrue: [ ^ self ].
	queued := true.
	" Allow re-lauching of the same task"
	applicationTask setNew.
	" enqueue the update task "
	element enqueueTask: applicationTask
]

{ #category : #accessing }
BlQueueBasedCommandApplicationStrategy >> weak: aBoolean [

	weak := aBoolean
]
