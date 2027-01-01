"
I am a measured span of text that Alexandrie can draw. My subclasses choose how to measure it.

## Variables

### Instance variables

- **cairoScaledFont** (`AeCairoScaledFont`): the font of my text at its size.
- **cairoGlyphsArray** (`AeCairoGlyphArray`): the glyphs of my text.

### Shared variables

- **TabStopWidth** (`Integer`): the width of a tabulation, 36 by default.
"
Class {
	#name : #BATextParagraphLeaf,
	#superclass : #BlTextParagraphSegmentLeaf,
	#instVars : [
		'cairoScaledFont',
		'cairoGlyphsArray'
	],
	#classVars : [
		'TabStopWidth'
	],
	#category : #'Bloc-Alexandrie-Text'
}

{ #category : #testing }
BATextParagraphLeaf class >> isAbstract [

	^ self == BATextParagraphLeaf
]

{ #category : #accessing }
BATextParagraphLeaf class >> tabStopWidth [
	^ TabStopWidth ifNil: [ TabStopWidth := 36 ]
]

{ #category : #accessing }
BATextParagraphLeaf class >> tabStopWidth: anInteger [
	TabStopWidth := anInteger
]

{ #category : #drawing }
BATextParagraphLeaf >> aeDrawOn: aeCanvas [

	self subclassResponsibility
]

{ #category : #accessing }
BATextParagraphLeaf >> color [
	"Return the color of my text"

	^ fontAndStyleBuilder color ifNil: [ Color black ]
]

{ #category : #accessing }
BATextParagraphLeaf >> tabStopWidth [
	^ self class tabStopWidth
]
