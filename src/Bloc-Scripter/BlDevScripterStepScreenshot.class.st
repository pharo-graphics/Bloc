"
I am a picture of the space attached to a `BlDevScripterStep`.

## Variables

### Instance variables

- **form** (`Form`): the picture.
"
Class {
	#name : #BlDevScripterStepScreenshot,
	#superclass : #BlDevScripterStepProperty,
	#instVars : [
		'form'
	],
	#category : #'Bloc-Scripter-Scripter-Properties'
}

{ #category : #accessing }
BlDevScripterStepScreenshot >> form [
	^ form
]

{ #category : #accessing }
BlDevScripterStepScreenshot >> form: anObject [
	form := anObject
]

{ #category : #testing }
BlDevScripterStepScreenshot >> isScreenshot [
	^ true
]
