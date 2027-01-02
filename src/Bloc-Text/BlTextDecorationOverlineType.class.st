"
I put the decoration line over the text.
"
Class {
	#name : #BlTextDecorationOverlineType,
	#superclass : #BlTextDecorationSingleType,
	#category : #'Bloc-Text-Text-Decoration'
}

{ #category : #accessing }
BlTextDecorationOverlineType class >> constructor [
	^ #overline
]

{ #category : #accessing }
BlTextDecorationOverlineType class >> label [
	^ 'Overline'
]
