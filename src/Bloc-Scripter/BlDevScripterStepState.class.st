"
I am the state of a `BlDevScripterStep` during the execution of a scenario. I give a name and a color to show it.

## Variables

### Class instance variables

- **uniqueInstance** (`BlDevScripterStepState`): only instance of each of my subclasses, released by `cleanUp`.
"
Class {
	#name : #BlDevScripterStepState,
	#superclass : #Object,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Scripter-Scripter-States'
}

{ #category : #cleanup }
BlDevScripterStepState class >> cleanUp [
	self resetUniqueInstance
	
]

{ #category : #accessing }
BlDevScripterStepState class >> default [
	^ self uniqueInstance
]

{ #category : #accessing }
BlDevScripterStepState class >> executing [
	^ BlDevScripterStepExecutingState default
]

{ #category : #accessing }
BlDevScripterStepState class >> failure [
	^ BlDevScripterStepFailureState default
]

{ #category : #accessing }
BlDevScripterStepState class >> haltHere [
	^ BlDevScripterStepHaltState default
]

{ #category : #testing }
BlDevScripterStepState class >> isAbstract [

	^ self == BlDevScripterStepState
]

{ #category : #accessing }
BlDevScripterStepState class >> ready [
	^ BlDevScripterStepReadyState default
]

{ #category : #cleanup }
BlDevScripterStepState class >> resetUniqueInstance [
	uniqueInstance := nil
]

{ #category : #accessing }
BlDevScripterStepState class >> success [
	^ BlDevScripterStepSuccessState default
]

{ #category : #accessing }
BlDevScripterStepState class >> uniqueInstance [
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #accessing }
BlDevScripterStepState >> color [
	<return: #Color>
	^ self subclassResponsibility
]

{ #category : #testing }
BlDevScripterStepState >> isHalt [
	^ false
]

{ #category : #accessing }
BlDevScripterStepState >> name [
	"Return the string representing the name of the receiver."
	^ self subclassResponsibility
]

{ #category : #testing }
BlDevScripterStepState >> wasExecuted [
	
	^ false
]
