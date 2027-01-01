"
I am the task that applies all the commands waiting in a queue of `BlEnqueuedCommand`, during a pulse. I evaluate my `finishedAction` at the end.

## Examples

```
BlCommandApplicationTask instanceDefault
```

## Design Rationale

- I share the queue of the strategy that creates me instead of copying it. So a command added while I am applying the others is applied in the same run.
- An element can be removed from its space between the moment I am enqueued and the pulse. Then I do not apply the commands: I enqueue another task in the element, which applies them when it is attached again.

## Usage

`BlQueueBasedCommandApplicationStrategy>>element:` creates me with `newCommandApplicationTask`, and gives me its element, its queue and the action to evaluate when I have finished. The strategy enqueues me in the element each time commands wait, and reuses me: it sends me `setNew` first, because a `BlTask` can be enqueued only once.

## Implementation Notes

- `finishedAction` is evaluated even when the commands are postponed.
- Without an element, I leave the commands in the queue.
"
Class {
	#name : #BlCommandApplicationTask,
	#superclass : #BlTask,
	#instVars : [
		'commandQueue',
		'finishedAction',
		'element',
		'postponedRequestTask'
	],
	#category : #'Bloc-CommandApplier-Tasks'
}

{ #category : #instances }
BlCommandApplicationTask class >> instanceDefault [
	"A task waiting to apply one command."

	<sampleInstance>
	^ self new
		  element: BlElement new;
		  commandQueue: (OrderedCollection with: BlEnqueuedCommand instanceDefault);
		  yourself
]

{ #category : #'api - running' }
BlCommandApplicationTask >> applyAll [

	element ifNil: [ ^ self ].
	self canApplyCommands ifFalse: [
		postponedRequestTask ifNotNil: [ ^ self ].
		postponedRequestTask := BlTaskAction new.
		postponedRequestTask action: [
			"Forget the task, so that the commands can be postponed again the next time the element is detached"
			postponedRequestTask := nil.
			self privateApplyAll ].
		element enqueueTask: postponedRequestTask.
		^ self ].

	self privateApplyAll
]

{ #category : #'api - running' }
BlCommandApplicationTask >> canApplyCommands [
	
	^ element isNotNil and: [ element isAttachedToSceneGraph ]
]

{ #category : #initialization }
BlCommandApplicationTask >> commandQueue: aQueue [
	
	commandQueue := aQueue
]

{ #category : #accessing }
BlCommandApplicationTask >> element: anElement [

	element := anElement
]

{ #category : #accessing }
BlCommandApplicationTask >> finishedAction: aValuable [

	finishedAction := aValuable
]

{ #category : #'api - running' }
BlCommandApplicationTask >> privateApplyAll [

	| nextInQueue |
	[ commandQueue isEmpty ] whileFalse: [
		nextInQueue := commandQueue removeFirst.
		nextInQueue applier applyCommand: nextInQueue command]
]

{ #category : #'api - running' }
BlCommandApplicationTask >> run [

	self applyAll.
	finishedAction value.
]
