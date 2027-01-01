"
I simulate what a user does with my target, such as a click or some typing.
"
Class {
	#name : #BlDevScripterInteractionStep,
	#superclass : #BlDevScripterTargetedStep,
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #initialization }
BlDevScripterInteractionStep >> initialize [
	super initialize.
	
	self onSelf
]
