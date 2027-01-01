"
I turn the mouse wheel over my target.

## Variables

### Instance variables

- **vector** (`BlVector`): movement of the wheel, zero by default. A positive y goes up and a positive x goes right.
"
Class {
	#name : #BlDevScripterMouseWheelStep,
	#superclass : #BlDevScripterInteractionStep,
	#instVars : [
		'vector'
	],
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #accessing }
BlDevScripterMouseWheelStep >> by: aPoint [
	self vector: aPoint asBlocVector
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> defaultLabel [
	^ 'Mouse wheel'
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> downBy: aNumber [
	self horizontallyBy: aNumber abs negated
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> horizontallyBy: aNumber [
	self vector: (BlVector x: 0 y: aNumber)
]

{ #category : #initialization }
BlDevScripterMouseWheelStep >> initialize [
	super initialize.
	
	vector := (0@0) asBlocVector
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> leftBy: aNumber [
	self verticallyBy: aNumber abs negated
]

{ #category : #actions }
BlDevScripterMouseWheelStep >> playOn: aScripter [
	| aTarget |
	
	aTarget := self target findTargetStartingInScripter: aScripter.
	
	self
		setMousePosition: (aTarget eventSimulator mouseWheelBy: self vector)
		in: aScripter.

	aScripter settle
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> rightBy: aNumber [
	self verticallyBy: aNumber abs
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> upBy: aNumber [
	self horizontallyBy: aNumber abs
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> vector [
	^ vector
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> vector: aBlVector [
	vector := aBlVector asBlocVector
]

{ #category : #accessing }
BlDevScripterMouseWheelStep >> verticallyBy: aNumber [
	self vector: (BlVector x: aNumber y: 0)
]
