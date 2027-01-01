"
I am an animation that goes from one value to another, and gives each intermediate value to a block.
I do not change the element myself. My subclasses compute the intermediate values of one kind of object.

## Variables

### Instance variables

- **from** (`Object`): the value at the start.
- **to** (`Object`): the value at the end.
- **stepAction** (`BlockClosure`): evaluated at each step with the value and the element. Both arguments are optional.
"
Class {
	#name : #BlTransition,
	#superclass : #BlAnimation,
	#instVars : [
		'from',
		'to',
		'stepAction'
	],
	#category : #'Bloc-Animation-Animation'
}

{ #category : #pulse }
BlTransition >> applyValue: aValue [

	self stepAction valueWithEnoughArguments: { aValue. self target }
]

{ #category : #accessing }
BlTransition >> from [

	^ from
]

{ #category : #accessing }
BlTransition >> from: anObject [

	from := anObject
]

{ #category : #accessing }
BlTransition >> onStepDo: aBlock [

	stepAction := aBlock
]

{ #category : #accessing }
BlTransition >> stepAction [

	^ stepAction
]

{ #category : #accessing }
BlTransition >> to [

	^ to
]

{ #category : #accessing }
BlTransition >> to: anObject [

	to := anObject
]
