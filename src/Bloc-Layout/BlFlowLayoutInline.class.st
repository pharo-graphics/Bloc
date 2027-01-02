"
I mean that the child is placed in the line after the previous one.
"
Class {
	#name : #BlFlowLayoutInline,
	#superclass : #BlFlowLayoutDisplay,
	#category : #'Bloc-Layout-Flow-Utilities'
}

{ #category : #testing }
BlFlowLayoutInline >> isFloating [
	^ false
]

{ #category : #testing }
BlFlowLayoutInline >> isInline [
	^ true
]
