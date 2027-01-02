"
I check that my target is an instance of a given class, subclasses excluded.

## Variables

### Instance variables

- **elementClass** (`Class`): expected class.
"
Class {
	#name : #BlDevScripterCheckElementClassStep,
	#superclass : #BlDevScripterCheckStep,
	#instVars : [
		'elementClass'
	],
	#category : #'Bloc-Scripter-Scripter-Steps'
}

{ #category : #accessing }
BlDevScripterCheckElementClassStep >> defaultLabel [
	^ 'Class: ', self elementClass asString
]

{ #category : #accessing }
BlDevScripterCheckElementClassStep >> elementClass [
	^ elementClass
]

{ #category : #accessing }
BlDevScripterCheckElementClassStep >> elementClass: anObject [
	elementClass := anObject
]

{ #category : #actions }
BlDevScripterCheckElementClassStep >> validateOn: anElement [
	self assert: self elementClass isNotNil.
	self assert: anElement class equals: self elementClass.
]
