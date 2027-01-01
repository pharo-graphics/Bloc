"
I am the style of a `BlTextDecoration` whose line is wavy.
Get an instance with `BlTextDecorationStyle class>>#wavy`.
"
Class {
	#name : #BlTextDecorationWavyStyle,
	#superclass : #BlTextDecorationStyle,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationWavyStyle class >> constructor [
	^ #wavy
]

{ #category : #accessing }
BlTextDecorationWavyStyle class >> label [
	^ 'Wavy'
]
