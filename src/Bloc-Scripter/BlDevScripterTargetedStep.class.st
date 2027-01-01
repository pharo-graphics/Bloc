"
I am a step applied to a target, found when I am played. By default it is the element of the scripter.

## Variables

### Instance variables

- **target** (`BlDevScripterTarget`): finds the object on which I act.
"
Class {
	#name : #BlDevScripterTargetedStep,
	#superclass : #BlDevScripterStep,
	#traits : 'TBlDevScripterTarget',
	#classTraits : 'TBlDevScripterTarget classTrait',
	#instVars : [
		'target'
	],
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #initialization }
BlDevScripterTargetedStep >> defaultTarget [
	^ BlDevScripterSelfEventTarget new
]

{ #category : #'targets - accessing and updating' }
BlDevScripterTargetedStep >> target [
	<return: #BlDevScripterEventTarget>

	^ target ifNil: [ target := self defaultTarget ]
]

{ #category : #'targets - accessing and updating' }
BlDevScripterTargetedStep >> target: aScripterEventTarget [
	target := aScripterEventTarget
]
