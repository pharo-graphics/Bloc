"
I keep the data that the steps of a `BlDevScripter` share, such as the model and the last position of the mouse.
I am stored in the root element of the space. Reading a key that is not set is an assertion failure.

## Variables

### Instance variables

- **dictionary** (`Dictionary`): my data by key.
"
Class {
	#name : #BlDevScripterUserData,
	#superclass : #Object,
	#instVars : [
		'dictionary'
	],
	#category : #'Bloc-Scripter-Scripter-Utilities'
}

{ #category : #accessing }
BlDevScripterUserData >> at: aSymbol [
	^ dictionary 
		at: aSymbol 
		ifAbsent: [ AssertionFailure signal: 'Scripter user data is not set: ', aSymbol printString ]
]

{ #category : #accessing }
BlDevScripterUserData >> at: aKey ifAbsent: anAbsentBlock [
	^ dictionary at: aKey ifAbsent: anAbsentBlock
]

{ #category : #accessing }
BlDevScripterUserData >> at: aKey ifAbsentPut: anAbsentBlock [
	^ dictionary at: aKey ifAbsentPut: anAbsentBlock
]

{ #category : #accessing }
BlDevScripterUserData >> at: aKey ifPresent: aPresentBlock ifAbsent: anAbsentBlock [
	^ dictionary at: aKey ifPresent: aPresentBlock ifAbsent: anAbsentBlock
]

{ #category : #accessing }
BlDevScripterUserData >> at: aKey ifPresent: aPresentBlock ifAbsentPut: anAbsentBlock [
	^ dictionary at: aKey ifPresent: aPresentBlock ifAbsentPut: anAbsentBlock
]

{ #category : #accessing }
BlDevScripterUserData >> at: aSymbol put: aValue [
	dictionary at: aSymbol put: aValue
]

{ #category : #testing }
BlDevScripterUserData >> includesKey: aKey [ 
	^ dictionary includesKey: aKey
]

{ #category : #initialization }
BlDevScripterUserData >> initialize [
	super initialize.
	dictionary := Dictionary new.
]

{ #category : #testing }
BlDevScripterUserData >> isEmpty [
	^ dictionary isEmpty
]

{ #category : #accessing }
BlDevScripterUserData >> model [
	^ self at: #scripterModel
]

{ #category : #accessing }
BlDevScripterUserData >> model: anObject [
	^ self at: #scripterModel put: anObject
]
