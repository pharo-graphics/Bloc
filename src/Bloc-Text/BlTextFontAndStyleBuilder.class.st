"
I collect what the attributes of a piece of text say about its font, color and decoration, then build the `BlFont` with `#font`.
A default value only applies when no attribute gives an explicit one.
`BlTextParagraphSegmentLeaf` uses me when it receives its span.

## Variables
### Instance variables
- **color** (`Color`): the explicit color of the text, or nil.
- **decoration** (`BlTextDecoration`): the decoration of the text, or nil.
- **defaultFontSize** (`Number`): the size in points to use without an explicit size.
- **defaultFontFamilyName** (`String`): the family name to use without an explicit one.
- **defaultColor** (`Color`): the color to use without an explicit one.
"
Class {
	#name : #BlTextFontAndStyleBuilder,
	#superclass : #Object,
	#traits : 'TBlFontDescriptor + TBlFont',
	#classTraits : 'TBlFontDescriptor classTrait + TBlFont classTrait',
	#instVars : [
		'color',
		'decoration',
		'defaultFontSize',
		'defaultFontFamilyName',
		'defaultColor'
	],
	#category : #'Bloc-Text-Text-Support'
}

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> color [
	"Return the color of the text, or the default one when the text has none"

	<return: #Color>
	^ color ifNil: [ defaultColor ]
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> color: aColor [
	color := aColor
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> decoration [
	<return: #BlTextDecoration>

	^ decoration
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> decoration: aBlTextDecoration [
	decoration := aBlTextDecoration
]

{ #category : #'text - style' }
BlTextFontAndStyleBuilder >> defaultColor: aColor [

	defaultColor := aColor
]

{ #category : #'font - name' }
BlTextFontAndStyleBuilder >> defaultFamilyName: aString [
	defaultFontFamilyName := aString
]

{ #category : #'font - size' }
BlTextFontAndStyleBuilder >> defaultFontSizePt: aNumber [

	defaultFontSize := aNumber
]

{ #category : #accessing }
BlTextFontAndStyleBuilder >> font [
	| aFont |
	
	aFont := BlFont new.
	
	self hasCustomFamilyName
		ifTrue: [ aFont familyName: self resolvedFontFamilyName ].
	self hasCustomFontSize
		ifTrue: [ aFont fontSize: self resolvedFontSize ].
	self hasCustomFontSlant
		ifTrue: [ aFont fontSlant: self fontSlant ].
	self hasCustomFontStretch
		ifTrue: [ aFont fontStretch: self fontStretch ].
	self hasCustomFontWeight
		ifTrue: [ aFont fontWeight: self fontWeight ].

	^ aFont
]

{ #category : #accessing }
BlTextFontAndStyleBuilder >> fontPropertiesTarget [
	<return: #TBlFont>

	^ self
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomColor [

	^ self color isNotNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomDecoration [
	^ decoration isNotNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFamilyName [
	^ fontFamilyName isNotNil or: [ defaultFontFamilyName isNotNil ]
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontSize [
	^ fontSize isNotNil or: [ defaultFontSize isNotNil ]
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontSlant [
	^ fontSlant isNotNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontStretch [
	^ fontStretch isNotNil
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontStyle [
	^ self hasCustomFontSlant or: [ self hasCustomFontStretch or: [ self hasCustomFontWeight ] ]
]

{ #category : #testing }
BlTextFontAndStyleBuilder >> hasCustomFontWeight [
	^ fontWeight isNotNil
]

{ #category : #'font - name' }
BlTextFontAndStyleBuilder >> resolvedFontFamilyName [
	<return: #String>
	
	^ self familyName ifNil: [ defaultFontFamilyName ]
]

{ #category : #'font - size' }
BlTextFontAndStyleBuilder >> resolvedFontSize [	
	<return: #BlValueWithUnit>

	^ fontSize
		ifNil: [ BlValueWithUnit pt: defaultFontSize ]
		ifNotNil: [ :aNotYetResolvedFontSize |
			BlValueWithUnit pt: (aNotYetResolvedFontSize unit
				resolveLengthForValue: aNotYetResolvedFontSize value
				parent: [ defaultFontSize ifNil: [ BlFont defaultFontSize ] ]
				global: [ defaultFontSize ifNil: [ BlFont defaultFontSize ] ]) ]
]
