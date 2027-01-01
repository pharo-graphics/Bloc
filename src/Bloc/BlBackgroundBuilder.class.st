"
I am the abstract superclass of the builders of `BlBackground`.
A background is immutable: I keep what can still change until `build` creates it.

## Variables

### Instance variables

- **opacity** (`Number`): the opacity of the background to build, between 0 and 1, 1.0 by default.
"
Class {
	#name : #BlBackgroundBuilder,
	#superclass : #Object,
	#traits : 'TBlDebug',
	#classTraits : 'TBlDebug classTrait',
	#instVars : [
		'opacity'
	],
	#category : #'Bloc-Basic-Background'
}

{ #category : #testing }
BlBackgroundBuilder class >> isAbstract [

	^ self == BlBackgroundBuilder
]

{ #category : #building }
BlBackgroundBuilder >> build [
	<return: #BlBackground>

	^ self subclassResponsibility
]

{ #category : #initialization }
BlBackgroundBuilder >> initialize [
	super initialize.
	
	opacity := 1.0
]

{ #category : #testing }
BlBackgroundBuilder >> isOpaque [

	^ self opacity closeTo: 1
]

{ #category : #accessing }
BlBackgroundBuilder >> opacity [
	<return: #Number>

	^ opacity
]

{ #category : #accessing }
BlBackgroundBuilder >> opacity: aNumber [
	self
		assert: [ aNumber between: 0.0 and: 1.0 ]
		description: [ 'Opacity value must be within interval [0..1]' ].

	opacity := aNumber
]
