"
I check that a value computed from my target is equal to an expected one. `BlDevScripterCheckElementEqualsStep` compares the target itself.

## Variables

### Instance variables

- **valueBlock** (`BlockClosure`): computes the value to check from the target and the user data.
- **equalsBlock** (`Object`): expected value, or a block that computes it from the target and the user data.
"
Class {
	#name : #BlDevScripterCheckElementValueStep,
	#superclass : #BlDevScripterCheckStep,
	#instVars : [
		'valueBlock',
		'equalsBlock'
	],
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #accessing }
BlDevScripterCheckElementValueStep >> defaultLabel [
	^ self valueBlock 
		ifNotNil: [ :aBlock | aBlock printStringLimitedTo: 42 ] 
		ifNil: [ self className ]
]

{ #category : #accessing }
BlDevScripterCheckElementValueStep >> equalsBlock [
	^ equalsBlock
]

{ #category : #accessing }
BlDevScripterCheckElementValueStep >> equalsBlock: anObject [
	equalsBlock := anObject
]

{ #category : #actions }
BlDevScripterCheckElementValueStep >> playOn: aScripter [
	| anElement |

	anElement := self target findTargetStartingInScripter: aScripter.
	self 
		assert: [ self valueBlock isNotNil ]
		description: [ 'Value block must be defined' ].
		
	self
		assert: (self valueBlock cull: anElement cull: aScripter userData)
		equals: (self equalsBlock isClosure
			ifTrue: [ self equalsBlock cull: anElement cull: aScripter userData ]
			ifFalse: [ self equalsBlock value ] )
]

{ #category : #accessing }
BlDevScripterCheckElementValueStep >> valueBlock [
	^ valueBlock
]

{ #category : #accessing }
BlDevScripterCheckElementValueStep >> valueBlock: anObject [
	valueBlock := anObject
]
