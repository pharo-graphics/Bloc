"
I move the mouse by a distance from its last position.
When the scripter has no position yet, I use the distance as the first position.

## Variables

### Instance variables

- **delta** (`Point`): distance of the move, `0@0` by default.
"
Class {
	#name : #BlDevScripterMouseMoveStep,
	#superclass : #BlDevScripterMouseStep,
	#instVars : [
		'delta'
	],
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #accessing }
BlDevScripterMouseMoveStep >> by: aPoint [
	delta := aPoint
]

{ #category : #accessing }
BlDevScripterMouseMoveStep >> defaultLabel [
	^ 'Mouse move'
]

{ #category : #accessing }
BlDevScripterMouseMoveStep >> delta [
	^ delta
]

{ #category : #accessing }
BlDevScripterMouseMoveStep >> delta: anObject [
	delta := anObject
]

{ #category : #initialization }
BlDevScripterMouseMoveStep >> initialize [
	super initialize.
	
	delta := 0@0
]

{ #category : #actions }
BlDevScripterMouseMoveStep >> playOn: aScripter [
	| anOldPositon aNewPosition |
	
	anOldPositon := (self hasMousePositionIn: aScripter)
		ifTrue: [ self getMousePositionIn: aScripter ]
		ifFalse: [ self delta ].

	aNewPosition := (self hasMousePositionIn: aScripter)
		ifTrue: [ anOldPositon + self delta ]
		ifFalse: [ anOldPositon ].
	
	self setMousePosition: aNewPosition in: aScripter.
	
	aScripter element eventSimulator mouseMoveFrom: anOldPositon to: aNewPosition.
	aScripter settle
]
