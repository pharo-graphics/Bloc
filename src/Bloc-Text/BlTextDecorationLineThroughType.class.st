"
I put the decoration line through the middle of the text.
"
Class {
	#name : #BlTextDecorationLineThroughType,
	#superclass : #BlTextDecorationSingleType,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationLineThroughType class >> constructor [
	^ #lineThrough
]

{ #category : #accessing }
BlTextDecorationLineThroughType class >> label [
	^ 'Line through'
]
