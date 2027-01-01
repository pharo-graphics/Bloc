"
I am the strategy that enqueues one `BlTaskAction` in the element for each command. The commands are applied in the next pulse, in the order in which they were added.

## Examples

```
BlTaskBasedCommandApplicationStrategy instanceDefault
```

## Design Rationale

- I count the waiting commands instead of keeping them: each task holds its command and its applier.
- Once a command is in the queue of the space, it is applied in the next pulse even if the element was removed from the space meanwhile. `BlQueueBasedCommandApplicationStrategy` waits for the next attachment instead.

## Usage

Use me when the commands are few and independent. When many commands are added in the same pulse, `BlQueueBasedCommandApplicationStrategy` creates fewer tasks. See `BlCommandApplicationStrategy` for the rest.

## Implementation Notes

- A command that raises an error is not subtracted from the count, so `hasPendingCommands` answers true from then on.
"
Class {
	#name : #BlTaskBasedCommandApplicationStrategy,
	#superclass : #BlCommandApplicationStrategy,
	#instVars : [
		'weak',
		'enqueuedCount'
	],
	#category : #'Bloc-CommandApplier-Strategies'
}

{ #category : #accessing }
BlTaskBasedCommandApplicationStrategy >> addCommand: aCommand from: aCommandApplier [

	weak ifTrue: [
			element isAttachedToSceneGraph ifFalse: [
					aCommandApplier applyCommand: aCommand.
					^ self ] ].
	enqueuedCount := enqueuedCount + 1.
	element enqueueTask: (BlTaskAction new action: [
				 aCommandApplier applyCommand: aCommand.
				 enqueuedCount := enqueuedCount - 1 ])
]

{ #category : #testing }
BlTaskBasedCommandApplicationStrategy >> hasPendingCommands [ 

	^ enqueuedCount > 0
]

{ #category : #initialization }
BlTaskBasedCommandApplicationStrategy >> initialize [ 

	super initialize.
	weak := true.
	enqueuedCount := 0
]

{ #category : #accessing }
BlTaskBasedCommandApplicationStrategy >> weak: anObject [

	weak := anObject
]
