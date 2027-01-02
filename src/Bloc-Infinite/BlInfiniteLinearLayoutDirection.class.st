"
I say toward which side `BlInfiniteLinearLayout` fills the space: the start or the end. My subclasses have one instance each, which I keep.

## Variables

### Class instance variables

- **start** (`BlInfiniteLinearLayoutDirectionStart`): the direction to the start, created on first use.
- **end** (`BlInfiniteLinearLayoutDirectionEnd`): the direction to the end, created on first use.
"
Class {
	#name : #BlInfiniteLinearLayoutDirection,
	#superclass : #Object,
	#classInstVars : [
		'start',
		'end'
	],
	#category : #'Bloc-Infinite-Layout-Linear-Support'
}

{ #category : #cleanup }
BlInfiniteLinearLayoutDirection class >> cleanUp [
	super cleanUp.
	
	start := nil.
	end := nil
]

{ #category : #accessing }
BlInfiniteLinearLayoutDirection class >> end [
	^ end ifNil: [ end := BlInfiniteLinearLayoutDirectionEnd new ]
]

{ #category : #testing }
BlInfiniteLinearLayoutDirection class >> isAbstract [

	^ self == BlInfiniteLinearLayoutDirection
]

{ #category : #accessing }
BlInfiniteLinearLayoutDirection class >> start [
	^ start ifNil: [ start := BlInfiniteLinearLayoutDirectionStart new ]
]

{ #category : #testing }
BlInfiniteLinearLayoutDirection >> isEnd [
	^ self subclassResponsibility
]

{ #category : #testing }
BlInfiniteLinearLayoutDirection >> isStart [
	^ self subclassResponsibility
]

{ #category : #converting }
BlInfiniteLinearLayoutDirection >> multiplier [
	<return: #Number>
	^ self subclassResponsibility
]
