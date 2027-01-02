"
A client announces me on a `BlTextStyler` to ask it to style a text.
The styler subscribes to me itself and gives the work to its launcher.
I am the request, and `BlStylerTextStyled` is the answer.

## Variables
### Instance variables
- **unstyledText** (`BlText`): the text to style.
- **referentElement** (`BlElement`): the element for which the styling is launched. The styling task can be enqueued in it.
"
Class {
	#name : #BlStylerTextStyleRequested,
	#superclass : #Announcement,
	#instVars : [
		'unstyledText',
		'referentElement'
	],
	#category : #'Bloc-Text-Text-Styler'
}

{ #category : #accessing }
BlStylerTextStyleRequested >> referentElement [

	^ referentElement
]

{ #category : #accessing }
BlStylerTextStyleRequested >> referentElement: anObject [

	referentElement := anObject
]

{ #category : #accessing }
BlStylerTextStyleRequested >> unstyledText [

	^ unstyledText
]

{ #category : #accessing }
BlStylerTextStyleRequested >> unstyledText: anObject [

	unstyledText := anObject
]
