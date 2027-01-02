"
I am the constraints of a child of an element with a `BlFlowLayout`.

## Variables

### Instance variables

- **newLine** (`Boolean`): true if the child must start a new line, false by default.
- **weight** (`Number`): part of the free length of its line that the child receives, compared with the weights of the other children of this line. 0 by default.
- **display** (`BlFlowLayoutDisplay`): how the child takes part in the flow: inline, the default, or float.
"
Class {
	#name : #BlFlowLayoutConstraints,
	#superclass : #BlLayoutConstraints,
	#instVars : [
		'newLine',
		'weight',
		'display'
	],
	#category : #'Bloc-Layout-Flow'
}

{ #category : #accessing }
BlFlowLayoutConstraints >> alignment [
	^ self horizontal alignment + self vertical alignment
]

{ #category : #initialization }
BlFlowLayoutConstraints >> defaultDisplay [
	^ BlFlowLayoutDisplay inline
]

{ #category : #initialization }
BlFlowLayoutConstraints >> defaultHorizontal [
	^ BlFlowLayoutConstraintsHorizontal new
]

{ #category : #initialization }
BlFlowLayoutConstraints >> defaultVertical [
	^ BlFlowLayoutConstraintsVertical new
]

{ #category : #accessing }
BlFlowLayoutConstraints >> display [
	^ display
]

{ #category : #accessing }
BlFlowLayoutConstraints >> float [
	display := BlFlowLayoutDisplay float
]

{ #category : #initialization }
BlFlowLayoutConstraints >> initialize [
	super initialize.
	
	newLine := false.
	weight := 0.
	display := self defaultDisplay
]

{ #category : #accessing }
BlFlowLayoutConstraints >> inline [
	display := BlFlowLayoutDisplay inline
]

{ #category : #testing }
BlFlowLayoutConstraints >> isNewLine [
	^ newLine
]

{ #category : #accessing }
BlFlowLayoutConstraints >> newLine: aBoolean [
	newLine := aBoolean
]

{ #category : #accessing }
BlFlowLayoutConstraints >> weight [
	^ weight
]

{ #category : #accessing }
BlFlowLayoutConstraints >> weight: aNumber [
	weight := aNumber
]
