"
I am the strategy that applies a command as soon as it is added, in the process of the sender. So I never have pending commands, and I do not use my element.

## Examples

```
BlImmediateCommandApplicationStrategy instanceDefault
```

## Design Rationale

- I let an applier always send its commands to a strategy, even when it does not want to delay them.

## Usage

Use me when the effect of a command is needed right after it is added. See `BlCommandApplicationStrategy` for the rest.
"
Class {
	#name : #BlImmediateCommandApplicationStrategy,
	#superclass : #BlCommandApplicationStrategy,
	#category : #'Bloc-CommandApplier-Strategies'
}

{ #category : #accessing }
BlImmediateCommandApplicationStrategy >> addCommand: aCommand from: aCommandApplier [

	aCommandApplier applyCommand: aCommand
]

{ #category : #testing }
BlImmediateCommandApplicationStrategy >> hasPendingCommands [

	^ false
]
