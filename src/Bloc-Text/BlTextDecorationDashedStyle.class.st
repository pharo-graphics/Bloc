"
I am the style of a `BlTextDecoration` whose line is dashed, made of short strokes.
Get an instance with `BlTextDecorationStyle class>>#dashed`.
"
Class {
	#name : #BlTextDecorationDashedStyle,
	#superclass : #BlTextDecorationStyle,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationDashedStyle class >> constructor [
	^ #dashed
]

{ #category : #accessing }
BlTextDecorationDashedStyle class >> label [
	^ 'Dashed'
]
