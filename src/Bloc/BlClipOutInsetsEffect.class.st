"
I am a clip out effect defined by insets.
The Alexandrie backend does not draw me.

## Variables

### Instance variables

- **insets** (`BlInsets`): the insets of the clip, empty by default.
"
Class {
	#name : #BlClipOutInsetsEffect,
	#superclass : #BlClipOutEffect,
	#instVars : [
		'insets'
	],
	#category : #'Bloc-Effect'
}

{ #category : #initialization }
BlClipOutInsetsEffect >> initialize [
	super initialize.
	
	insets := BlInsets empty
]

{ #category : #accessing }
BlClipOutInsetsEffect >> insets [
	<return: #BlInsets>

	^ insets
]

{ #category : #accessing }
BlClipOutInsetsEffect >> insets: aBlInsets [
	insets := aBlInsets
]
