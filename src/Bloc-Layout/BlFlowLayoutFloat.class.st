"
I mean that the child floats: the next lines go around it.
"
Class {
	#name : #BlFlowLayoutFloat,
	#superclass : #BlFlowLayoutDisplay,
	#category : #'Bloc-Layout-Flow-Utilities'
}

{ #category : #testing }
BlFlowLayoutFloat >> isFloating [
	^ true
]

{ #category : #testing }
BlFlowLayoutFloat >> isInline [
	^ false
]
