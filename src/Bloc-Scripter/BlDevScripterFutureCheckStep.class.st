"
I am the answer of `check` and `assert`, before the user says what to check.
When the user does, I add the real check to my parent and give it my label and my target. After that, I forward the changes of label and target to it. I am never added to the steps myself.

## Variables

### Instance variables

- **parent** (`TBlDevScripterCheckStepCreation`): scripter or group of steps that receives the real check.
- **hasCustomTarget** (`Boolean`): true when the user chose a target before the kind of check.
- **realStep** (`BlDevScripterStep`): check that replaces me, `nil` until the user chooses it.
"
Class {
	#name : #BlDevScripterFutureCheckStep,
	#superclass : #BlDevScripterCheckStep,
	#traits : 'TBlDevScripterCheckStep + TBlDevScripterCheckStepCreation + TBlDevScripterCompositeStepTarget',
	#classTraits : 'TBlDevScripterCheckStep classTrait + TBlDevScripterCheckStepCreation classTrait + TBlDevScripterCompositeStepTarget classTrait',
	#instVars : [
		'parent',
		'hasCustomTarget',
		'realStep'
	],
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #adding }
BlDevScripterFutureCheckStep >> addStep: aScripterTask [
	<return: #BlDevScripterStep>
	self hasCustomLabel ifTrue: [ aScripterTask label: self label ].
	self hasCustomTarget ifTrue: [ aScripterTask target: self target ].
	self realStep: aScripterTask.
	^ self parent addStep: aScripterTask.
]

{ #category : #accessing }
BlDevScripterFutureCheckStep >> hasCustomTarget [
	
	^ hasCustomTarget
]

{ #category : #'targets - accessing and updating' }
BlDevScripterFutureCheckStep >> hasRealStep [
	
	^ realStep isNotNil
]

{ #category : #initialization }
BlDevScripterFutureCheckStep >> initialize [
	super initialize.
	hasCustomTarget := false.
]

{ #category : #accessing }
BlDevScripterFutureCheckStep >> label: anObject [
	self hasRealStep
		ifFalse: [ super label: anObject ]
		ifTrue: [ self realStep label: anObject ]
]

{ #category : #accessing }
BlDevScripterFutureCheckStep >> parent [
	^ parent
]

{ #category : #accessing }
BlDevScripterFutureCheckStep >> parent: anObject [
	parent := anObject
]

{ #category : #'targets - accessing and updating' }
BlDevScripterFutureCheckStep >> previousTarget [
	<return: #BlDevScripterEventTarget>
	^ self parent previousTarget
]

{ #category : #accessing }
BlDevScripterFutureCheckStep >> realStep [
	<return: #BlDevScripterStep>
	^ realStep
]

{ #category : #accessing }
BlDevScripterFutureCheckStep >> realStep: aScripterTask [
	realStep := aScripterTask
]

{ #category : #'targets - accessing and updating' }
BlDevScripterFutureCheckStep >> target: aScripterEventTarget [
	self hasRealStep
		ifFalse: [ 
			super target: aScripterEventTarget.
			hasCustomTarget := true ]
		ifTrue: [ 
			self realStep target: aScripterEventTarget ]
]

{ #category : #'targets - accessing and updating' }
BlDevScripterFutureCheckStep >> updateTarget: aScripterEventTarget [
	self hasRealStep 
		ifFalse: [ super updateTarget: aScripterEventTarget ]
		ifTrue: [ self realStep updateTarget: aScripterEventTarget ]
]
