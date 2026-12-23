"
I give a foreground to the characters that do not have one of their own. A `BlTextForegroundAttribute` on the same characters wins over me, whichever was added first.

A widget uses me to draw a text in the colors of its theme and to keep the colors that the text already has. `BlFontSizeDefaultAttribute` and `BlFontFamilyDefaultAttribute` do the same for the font.

Example:

	'gray' asRopedText defaultForeground: Color gray
"
Class {
	#name : #BlTextForegroundDefaultAttribute,
	#superclass : #BlTextForegroundAttribute,
	#category : #'Bloc-Text-Text-Attributes'
}

{ #category : #'text style' }
BlTextForegroundDefaultAttribute >> applyOnFontAndStyleBuilder: aBlTextFontAndStyleBuilder [

	aBlTextFontAndStyleBuilder defaultColor: self paint
]

{ #category : #printing }
BlTextForegroundDefaultAttribute >> printOn: aStream [

	aStream
		nextPutAll: 'text-foreground-default: ';
		print: self paint
]
