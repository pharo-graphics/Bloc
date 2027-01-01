"
I am sent when a key is pressed, and again while the key is held.

## Variables

### Instance variables

- **isRepeated** (`Boolean`): true when I am sent because the key is held, false by default.
"
Class {
	#name : #BlKeyDownEvent,
	#superclass : #BlKeyboardEvent,
	#instVars : [
		'isRepeated'
	],
	#category : #'Bloc-Events'
}

{ #category : #initialization }
BlKeyDownEvent >> initialize [

	super initialize.

	isRepeated := false
]

{ #category : #accessing }
BlKeyDownEvent >> isRepeated [

	^ isRepeated
]

{ #category : #accessing }
BlKeyDownEvent >> isRepeated: aBoolean [

	isRepeated := aBoolean
]

{ #category : #sending }
BlKeyDownEvent >> sendTo: anObject [
	anObject keyDownEvent: self
]
