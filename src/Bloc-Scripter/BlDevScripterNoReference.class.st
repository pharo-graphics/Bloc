"
I am the reference of a `BlDevScripterStep` whose origin is not known.

## Variables

### Class instance variables

- **uniqueInstance** (`BlDevScripterNoReference`): my only instance, released by `cleanUp`.
"
Class {
	#name : #BlDevScripterNoReference,
	#superclass : #BlDevScripterReference,
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Scripter-Scripter-Properties'
}

{ #category : #cleanup }
BlDevScripterNoReference class >> cleanUp [
	self resetUniqueInstance
]

{ #category : #cleanup }
BlDevScripterNoReference class >> resetUniqueInstance [
	uniqueInstance := nil
]

{ #category : #accessing }
BlDevScripterNoReference class >> uniqueInstance [ 
	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]
