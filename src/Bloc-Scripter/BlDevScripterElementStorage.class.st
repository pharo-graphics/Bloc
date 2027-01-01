"
I store in the scripter the element that my block answers. The next steps then act on this element.
`BlDevScripterSetStep>>#element:` creates me.

## Variables

### Instance variables

- **block** (`BlockClosure`): receives the target of the step and the scripter, both optional, and must answer a `BlElement`.
"
Class {
	#name : #BlDevScripterElementStorage,
	#superclass : #BlDevScripterSetStepStorage,
	#instVars : [
		'block'
	],
	#category : #'Bloc-Scripter-Scripter-Storage'
}

{ #category : #accessing }
BlDevScripterElementStorage >> block [
	^ block
]

{ #category : #accessing }
BlDevScripterElementStorage >> block: anObject [
	block := anObject
]

{ #category : #printing }
BlDevScripterElementStorage >> printOn: aStream [
	self block ifNil: [ ^ super printOn: aStream ].
	aStream 
		nextPutAll: 'Set Element: ';
		print: self block
]

{ #category : #storing }
BlDevScripterElementStorage >> storeFrom: aTarget scripter: aScripter [
	| anElement |
	anElement := self block cull: aTarget cull: aScripter.
	self 
		assert: [ anElement isKindOf: BlElement ] 
		description: [ 'An element must be stored' ].
	aScripter element: anElement.
	aScripter settle.
]
