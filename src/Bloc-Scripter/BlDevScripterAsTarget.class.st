"
I answer the scripter itself. `BlDevScripterSetStep` uses me as its default target.
An element cannot give me a target, so searching me from an element signals an `AssertionFailure`.
"
Class {
	#name : #BlDevScripterAsTarget,
	#superclass : #BlDevScripterTarget,
	#category : #'Bloc-Scripter-Scripter-Targets'
}

{ #category : #searching }
BlDevScripterAsTarget >> findTargetIn: anElement [
	<return: #BlElement>
	AssertionFailure signal: 'Scripter cannot be accessed from an element'
]

{ #category : #searching }
BlDevScripterAsTarget >> findTargetStartingInScripter: aScripter [
	^ aScripter
]

{ #category : #accessing }
BlDevScripterAsTarget >> identifier [
	^ 'model'
]

{ #category : #printing }
BlDevScripterAsTarget >> printOn: aStream [
	aStream nextPutAll: 'Scripter Model'.
]
