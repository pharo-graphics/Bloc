"
I am the target of a step that has none yet. The first target given to the step replaces me.
Searching me signals an `AssertionFailure`.

Get me with `BlDevScripterTarget class>>#null`.

## Variables

### Class instance variables

- **uniqueInstance** (`BlDevScripterNullTarget`): the instance shared by all the steps.
"
Class {
	#name : #BlDevScripterNullTarget,
	#superclass : #BlDevScripterTarget,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Scripter-Scripter-Targets'
}

{ #category : #cleanup }
BlDevScripterNullTarget class >> cleanUp [
	self resetUniqueInstance
]

{ #category : #cleanup }
BlDevScripterNullTarget class >> resetUniqueInstance [
	uniqueInstance := nil
]

{ #category : #accessing }
BlDevScripterNullTarget class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #searching }
BlDevScripterNullTarget >> findTargetIn: anElement [
	<return: #BlElement>

	AssertionFailure signal: 'Target is not defined'
]

{ #category : #searching }
BlDevScripterNullTarget >> findTargetStartingInScripter: aScripter [
	AssertionFailure signal: 'Target is not defined'
]

{ #category : #accessing }
BlDevScripterNullTarget >> identifier [
	^ 'null'
]

{ #category : #printing }
BlDevScripterNullTarget >> printOn: aStream [
	aStream nextPutAll: 'null'
]

{ #category : #updating }
BlDevScripterNullTarget >> updateUsing: aScripterEventTarget on: aStep [
	aStep target: aScripterEventTarget
	
]
