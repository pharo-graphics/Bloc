"
I am the direction from left to right.
"
Class {
	#name : #BlFlowLayoutLeftToRight,
	#superclass : #BlFlowLayoutDirection,
	#category : #'Bloc-Layout-Flow-Utilities'
}

{ #category : #testing }
BlFlowLayoutLeftToRight >> isLeftToRight [
	^ true
]

{ #category : #testing }
BlFlowLayoutLeftToRight >> isRightToLeft [
	^ false
]
