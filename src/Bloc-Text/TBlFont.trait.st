"
I store the properties of a font.
My accessors are private: use me together with `TBlFontDescriptor`, which gives the public API to read and change them.

## Variables
### Instance variables
- **fontFamilyName** (`String`): the family name of the font.
- **fontSize** (`BlValueWithUnit`): the size of the font with its unit.
- **fontStretch** (`BlFontStretch`): how narrow or wide the characters are.
- **fontSlant** (`BlFontSlant`): the slant of the characters.
- **fontWeight** (`BlFontWeight`): the thickness of the strokes.
"
Trait {
	#name : #TBlFont,
	#instVars : [
		'fontFamilyName',
		'fontSize',
		'fontStretch',
		'fontSlant',
		'fontWeight'
	],
	#category : #'Bloc-Text-Font'
}

{ #category : #private }
TBlFont >> privateFontFamilyName [
	<return: #String>

	^ fontFamilyName
]

{ #category : #private }
TBlFont >> privateFontFamilyName: aString [
	fontFamilyName := aString
]

{ #category : #private }
TBlFont >> privateFontSize [
	<return: #BlValueWithUnit>

	^ fontSize
]

{ #category : #private }
TBlFont >> privateFontSize: aBlValueWithUnit [
	fontSize := aBlValueWithUnit
]

{ #category : #private }
TBlFont >> privateFontSlant [
	<return: #BlFontSlant>

	^ fontSlant
]

{ #category : #private }
TBlFont >> privateFontSlant: aBlFontSlant [
	fontSlant := aBlFontSlant
]

{ #category : #private }
TBlFont >> privateFontStretch [
	<return: #BlFontStretch>

	^ fontStretch
]

{ #category : #private }
TBlFont >> privateFontStretch: aBlFontStretch [
	fontStretch := aBlFontStretch
]

{ #category : #private }
TBlFont >> privateFontWeight [
	<return: #BlFontWeight>

	^ fontWeight
]

{ #category : #private }
TBlFont >> privateFontWeight: aBlFontWeight [
	fontWeight := aBlFontWeight
]
