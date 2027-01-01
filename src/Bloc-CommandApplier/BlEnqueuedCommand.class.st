"
I am a command waiting in the queue of a `BlQueueBasedCommandApplicationStrategy`, with the applier that will apply it.

## Examples

```
BlEnqueuedCommand instanceDefault
```

## Design Rationale

- I keep the applier with the command because several appliers can add commands to the same strategy.

## Usage

`BlQueueBasedCommandApplicationStrategy>>addCommand:from:` creates me. `BlCommandApplicationTask` removes me from the queue and sends `applyCommand:` to my applier with my command. I am used once.
"
Class {
	#name : #BlEnqueuedCommand,
	#superclass : #Object,
	#instVars : [
		'command',
		'applier'
	],
	#category : #'Bloc-CommandApplier-Tasks'
}

{ #category : #instances }
BlEnqueuedCommand class >> instanceDefault [
	"Strings stand for the command and its applier: I only keep them together."

	<sampleInstance>
	^ self new
		  command: 'a command';
		  applier: 'the object that applies it';
		  yourself
]

{ #category : #accessing }
BlEnqueuedCommand >> applier [

	^ applier
]

{ #category : #accessing }
BlEnqueuedCommand >> applier: anObject [

	applier := anObject
]

{ #category : #accessing }
BlEnqueuedCommand >> command [

	^ command
]

{ #category : #accessing }
BlEnqueuedCommand >> command: aCommand [

	command := aCommand
]
