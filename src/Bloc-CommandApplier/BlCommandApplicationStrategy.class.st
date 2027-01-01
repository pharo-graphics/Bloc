"
I decide when a command that changes an element is applied: at once, or in the next pulse of the space of the element. I am abstract, and each of my subclasses is one answer.

A command is any object. An applier is any object that understands `applyCommand:`. The applier gives me its commands with `addCommand:from:`, and I send them back to it with `applyCommand:` when it is time.

## Examples

```
BlCommandApplicationStrategy instanceDefault
```

## Design Rationale

- When to apply a command is separated from what the command does, so an applier changes its timing by changing its strategy only.
- The applier is an argument of `addCommand:from:` instead of a part of my state, so several appliers can share a strategy.
- I never look into a command, so the classes of commands need no common superclass.
- `BlImmediateCommandApplicationStrategy` applies a command at once. `BlTaskBasedCommandApplicationStrategy` uses one task for each command, and `BlQueueBasedCommandApplicationStrategy` one task for all the waiting commands.

## Usage

1. An applier creates an instance of one of my subclasses, and gives it with `element:` the element whose pulse applies the commands. `element:` must be sent before the first command is added.
2. The applier sends me `addCommand:from:` for each command, with itself as the second argument.
3. I send `applyCommand:` to the applier, now or later.
4. `hasPendingCommands` tells whether some commands still wait, for the clients that need the element to be up to date.

The two strategies that wait can be weak, and are so by default (`weak:`). A weak strategy applies a command at once when its element is not attached to a scene graph, since no pulse would do it. If other commands still wait at that moment, the new one is applied before them. When it is not weak, the commands wait until the element is attached.

To define another timing, subclass me and define `addCommand:from:` and `hasPendingCommands`.
"
Class {
	#name : #BlCommandApplicationStrategy,
	#superclass : #Object,
	#instVars : [
		'element'
	],
	#category : #'Bloc-CommandApplier-Strategies'
}

{ #category : #instances }
BlCommandApplicationStrategy class >> instanceDefault [
	"A strategy for an element that is in no space. When I am abstract, I answer an instance of one of my subclasses."

	<sampleInstance>
	| strategyClass |
	strategyClass := self isAbstract
		                 ifTrue: [ BlImmediateCommandApplicationStrategy ]
		                 ifFalse: [ self ].
	^ strategyClass new
		  element: BlElement new;
		  yourself
]

{ #category : #testing }
BlCommandApplicationStrategy class >> isAbstract [

	^ self == BlCommandApplicationStrategy
]

{ #category : #accessing }
BlCommandApplicationStrategy >> addCommand: aCommand from: aCommandApplier [

	self subclassResponsibility 
]

{ #category : #accessing }
BlCommandApplicationStrategy >> element: anElement [

	element := anElement
]

{ #category : #testing }
BlCommandApplicationStrategy >> hasPendingCommands [

	^ self subclassResponsibility 
]
