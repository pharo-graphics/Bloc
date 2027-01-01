"
I hold the sizing constraint that all layouts share for one axis: whether the element has an exact size, fits its content or matches its parent.

## Variables

### Instance variables

- **resizer** (`BlLayoutResizer`): the strategy that gives the size of the element on this axis. It is an exact size of 50 by default.
"
Class {
	#name : #BlLayoutCommonConstraintsAxis,
	#superclass : #BlLayoutConstraintsAxis,
	#instVars : [
		'resizer'
	],
	#category : #'Bloc-Layouts-Basic'
}

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> exact: aNumber [
	self resizer: (BlLayoutResizer exact: aNumber asFloat)
]

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> fitContent [
	self resizer: BlLayoutResizer fitContent
]

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> fitContentLimited [
	self resizer: BlLayoutResizer fitContentLimited
]

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> fitContentLimitedOffset: aNumber [
	self resizer: (BlLayoutResizer fitContentLimitedOffset: aNumber)
]

{ #category : #initialization }
BlLayoutCommonConstraintsAxis >> initialize [
	super initialize.
	
	resizer := BlLayoutResizer exact: 50.0
]

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> isExact [
	
	^ self resizer isExact 
]

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> isFitContent [
	
	^ self resizer isFitContent 
]

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> isMatchParent [
	
	^ self resizer isMatchParent 
]

{ #category : #resizing }
BlLayoutCommonConstraintsAxis >> matchParent [
	self resizer: BlLayoutResizer matchParent
]

{ #category : #accessing }
BlLayoutCommonConstraintsAxis >> requestedHeightIn: anElement [

	^ self resizer requestedHeightIn: anElement
]

{ #category : #accessing }
BlLayoutCommonConstraintsAxis >> requestedWidthIn: anElement [

	^ self resizer requestedWidthIn: anElement
]

{ #category : #accessing }
BlLayoutCommonConstraintsAxis >> resizer [
	<return: #BlLayoutResizer>

	^ resizer
]

{ #category : #accessing }
BlLayoutCommonConstraintsAxis >> resizer: aBlLayoutResizer [

	resizer := aBlLayoutResizer
]
