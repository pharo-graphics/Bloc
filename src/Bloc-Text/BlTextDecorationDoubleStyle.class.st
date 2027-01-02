"
I am the style of a `BlTextDecoration` whose line is double, made of two parallel lines.
Get an instance with `BlTextDecorationStyle class>>#double`.
"
Class {
	#name : #BlTextDecorationDoubleStyle,
	#superclass : #BlTextDecorationStyle,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationDoubleStyle class >> constructor [
	^ #double
]

{ #category : #accessing }
BlTextDecorationDoubleStyle class >> label [
	^ 'Double'
]
