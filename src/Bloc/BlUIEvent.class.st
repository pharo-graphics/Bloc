"
I am the abstract superclass of the events that come from the user: mouse, keyboard, text input, shortcut and focus.
I keep the modifier keys that were pressed at that time.

## Variables

### Instance variables

- **modifiers** (`BlKeyModifiers`): the modifier keys pressed when the event happened, none by default.
"
Class {
	#name : #BlUIEvent,
	#superclass : #BlEvent,
	#instVars : [
		'modifiers'
	],
	#category : #'Bloc-Events'
}

{ #category : #converting }
BlUIEvent >> asDictionaryForExport [
	^ super asDictionaryForExport
		at: #modifiers put: modifiers printString;
		yourself
]

{ #category : #initialization }
BlUIEvent >> initialize [
	super initialize.

	modifiers := BlKeyModifiers new
]

{ #category : #testing }
BlUIEvent >> isUIEvent [
	^ true
]

{ #category : #accessing }
BlUIEvent >> modifiers [
	<return: #BlKeyModifiers>

	^ modifiers
]

{ #category : #accessing }
BlUIEvent >> modifiers: aBlKeyModifiers [
	 modifiers := aBlKeyModifiers
]

{ #category : #printing }
BlUIEvent >> printExtraDetailsOn: aStream [

	<ignoreChanelCleaners: #( #ChanelEmptyConditionalSimplifierCleaner )>
	super printExtraDetailsOn: aStream.

	modifiers isEmpty ifFalse: [
			aStream
				nextPutAll: ' modifiers: ';
				print: modifiers ]
]
