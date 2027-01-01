"
I say in which order `BlInfiniteLinearLayout` takes the items of the data source. My multiplier is the step from one position to the next. My subclasses have one instance each, which I keep.

## Variables

### Class instance variables

- **head** (`BlInfiniteLinearLayoutItemDirectionHead`): the direction to the first item, created on first use.
- **tail** (`BlInfiniteLinearLayoutItemDirectionTail`): the direction to the last item, created on first use.
"
Class {
	#name : #BlInfiniteLinearLayoutItemDirection,
	#superclass : #Object,
	#classInstVars : [
		'head',
		'tail'
	],
	#category : #'Bloc-Infinite-Layout-Linear-Support'
}

{ #category : #cleanup }
BlInfiniteLinearLayoutItemDirection class >> cleanUp [
	super cleanUp.
	
	tail := nil.
	head := nil
]

{ #category : #accessing }
BlInfiniteLinearLayoutItemDirection class >> head [
	^ head ifNil: [ head := BlInfiniteLinearLayoutItemDirectionHead new ]
]

{ #category : #testing }
BlInfiniteLinearLayoutItemDirection class >> isAbstract [

	^ self == BlInfiniteLinearLayoutItemDirection
]

{ #category : #accessing }
BlInfiniteLinearLayoutItemDirection class >> tail [
	^ tail ifNil: [ tail := BlInfiniteLinearLayoutItemDirectionTail new ]
]

{ #category : #converting }
BlInfiniteLinearLayoutItemDirection >> multiplier [
	<return: #Number>
	^ self subclassResponsibility
]
