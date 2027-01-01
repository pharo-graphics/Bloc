"
I check that my target is equal to an expected object.

## Variables

### Instance variables

- **equalsBlock** (`Object`): expected object, or a block that computes it from the target and the user data.
"
Class {
	#name : #BlDevScripterCheckElementEqualsStep,
	#superclass : #BlDevScripterCheckStep,
	#instVars : [
		'equalsBlock'
	],
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #accessing }
BlDevScripterCheckElementEqualsStep >> defaultLabel [
	^ self equalsBlock 
		ifNotNil: [ :aBlock | aBlock printStringLimitedTo: 42 ] 
		ifNil: [ self className ]
]

{ #category : #accessing }
BlDevScripterCheckElementEqualsStep >> equalsBlock [
	^ equalsBlock
]

{ #category : #accessing }
BlDevScripterCheckElementEqualsStep >> equalsBlock: anObject [
	equalsBlock := anObject
]

{ #category : #actions }
BlDevScripterCheckElementEqualsStep >> playOn: aScripter [
	| anElement |

	anElement := self target findTargetStartingInScripter: aScripter.
	self 
		assert: [ self equalsBlock isNotNil ]
		description: [ 'Equals block must be defined' ].
		
	self
		assert: anElement
		equals: (self equalsBlock isClosure
			ifTrue: [ self equalsBlock cull: anElement cull: aScripter userData ]
			ifFalse: [ self equalsBlock value ] )
]
