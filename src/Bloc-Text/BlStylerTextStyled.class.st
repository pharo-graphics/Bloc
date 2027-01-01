"
I am announced by a `BlTextStyler` when a styling is finished.

## Variables
### Instance variables
- **styledText** (`BlText`): the result of the styling, a styled copy of the text given to the styler.
"
Class {
	#name : #BlStylerTextStyled,
	#superclass : #Announcement,
	#instVars : [
		'styledText'
	],
	#category : #'Bloc-Text-Text-Styler'
}

{ #category : #'instance creation' }
BlStylerTextStyled class >> styledText: aBlText [

	^ self new styledText: aBlText
]

{ #category : #accessing }
BlStylerTextStyled >> styledText [

	^ styledText
]

{ #category : #accessing }
BlStylerTextStyled >> styledText: aBlText [

	styledText := aBlText
]
