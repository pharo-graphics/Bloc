"
I am the style of a `BlTextDecoration` whose line is one continuous line.
I am the default style of a decoration.
Get an instance with `BlTextDecorationStyle class>>#solid`.
"
Class {
	#name : #BlTextDecorationSolidStyle,
	#superclass : #BlTextDecorationStyle,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationSolidStyle class >> constructor [
	^ #solid
]

{ #category : #accessing }
BlTextDecorationSolidStyle class >> label [
	^ 'Solid'
]
