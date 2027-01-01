"
I am the superclass of the objects that scroll an element to a target in several animated steps. I know if the scroll is running and if it did its first step.

## Variables

### Instance variables

- **isRunning** (`Boolean`): whether the scroll is running.
- **pendingInitialRun** (`Boolean`): whether the first step is still to do.
"
Class {
	#name : #BlSmoothScroller,
	#superclass : #Object,
	#instVars : [
		'isRunning',
		'pendingInitialRun'
	],
	#category : #'Bloc-Infinite-Scrollable-Core'
}

{ #category : #testing }
BlSmoothScroller class >> isAbstract [

	^ self == BlSmoothScroller
]

{ #category : #initialization }
BlSmoothScroller >> initialize [

	super initialize.

	isRunning := false.
	pendingInitialRun := true
]

{ #category : #testing }
BlSmoothScroller >> isPendingInitialRun [

	^ pendingInitialRun
]

{ #category : #testing }
BlSmoothScroller >> isRunning [

	^ isRunning
]

{ #category : #scrolling }
BlSmoothScroller >> scrollBy: aPoint [

	self subclassResponsibility
]
