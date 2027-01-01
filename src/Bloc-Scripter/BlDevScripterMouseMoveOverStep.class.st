"
I move the mouse from its last position to the center of my target.
"
Class {
	#name : #BlDevScripterMouseMoveOverStep,
	#superclass : #BlDevScripterInteractionStep,
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #accessing }
BlDevScripterMouseMoveOverStep >> defaultLabel [
	^ 'Mouse move over'
]

{ #category : #actions }
BlDevScripterMouseMoveOverStep >> playOn: aScripter [
	| aTarget anOldPositon aNewPosition |
	
	aTarget := self target findTargetStartingInScripter: aScripter.
	
	anOldPositon := (self hasMousePositionIn: aScripter)
		ifTrue: [ self getMousePositionIn: aScripter ]
		ifFalse: [ 0@0 ].

	aNewPosition := aTarget bounds inSpace center.
	
	self setMousePosition: aNewPosition in: aScripter.
	
	aScripter element eventSimulator mouseMoveFrom: anOldPositon to: aNewPosition.
	aScripter settle
]
