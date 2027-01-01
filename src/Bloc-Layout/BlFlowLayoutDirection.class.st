"
I represent the direction in which the children of a flow layout follow each other in a line.
"
Class {
	#name : #BlFlowLayoutDirection,
	#superclass : #Object,
	#category : #'Bloc-Layout-Flow-Utilities'
}

{ #category : #testing }
BlFlowLayoutDirection class >> isAbstract [

	^ self == BlFlowLayoutDirection
]

{ #category : #testing }
BlFlowLayoutDirection >> isLeftToRight [
	^ self subclassResponsibility
]

{ #category : #testing }
BlFlowLayoutDirection >> isRightToLeft [
	^ self subclassResponsibility
]
