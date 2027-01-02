"
I am the style of a `BlTextDecoration` whose line is dotted, made of points.
Get an instance with `BlTextDecorationStyle class>>#dotted`.
"
Class {
	#name : #BlTextDecorationDottedStyle,
	#superclass : #BlTextDecorationStyle,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationDottedStyle class >> constructor [
	^ #dotted
]

{ #category : #accessing }
BlTextDecorationDottedStyle class >> label [
	^ 'Dotted'
]
