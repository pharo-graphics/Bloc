"
I put the decoration line under the text.
"
Class {
	#name : #BlTextDecorationUnderlineType,
	#superclass : #BlTextDecorationSingleType,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationUnderlineType class >> constructor [
	^ #underline
]

{ #category : #accessing }
BlTextDecorationUnderlineType class >> label [
	^ 'Underline'
]
