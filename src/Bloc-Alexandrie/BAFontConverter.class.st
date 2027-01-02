"
I find the Alexandrie face that draws a `BlFont`.
When the family has no face with the exact style, I take the closest one: the slant is chosen first, then the weight, as in CSS. An unknown family gives the default face.

## Variables

### Instance variables

- **slantTranslator** (`IdentityDictionary`): `BlFontSlant` -> `AeFontSlant`.
- **stretchTranslator** (`IdentityDictionary`): `BlFontStretch` -> `AeFontStretch`.
- **weightTranslator** (`IdentityDictionary`): `BlFontWeight` -> `AeFontWeight`.

### Class instance variables

- **uniqueInstance** (`BAFontConverter`): the shared instance, created on demand.
"
Class {
	#name : #BAFontConverter,
	#superclass : #Object,
	#instVars : [
		'slantTranslator',
		'stretchTranslator',
		'weightTranslator'
	],
	#classInstVars : [
		'uniqueInstance'
	],
	#category : #'Bloc-Alexandrie-Text'
}

{ #category : #accessing }
BAFontConverter class >> uniqueInstance [

	^ uniqueInstance ifNil: [ uniqueInstance := self new ]
]

{ #category : #converting }
BAFontConverter >> closestFaceFor: aBlFont [
	"Answer the face of the family that looks the most like aBlFont, or the default face if the family is unknown.
	As in CSS, the slant is chosen first, then the weight. Oblique and italic replace each other."

	| manager entries slantedLikeFont weight |
	manager := AeFontManager globalInstance.
	entries := manager entriesByFamilyName at: aBlFont familyName asLowercase ifAbsent: [ ^ manager defaultFace ].
	slantedLikeFont := entries select: [ :entry | entry slant = AeFontSlant normal = (aBlFont fontSlant = BlFontSlant normal) ].
	slantedLikeFont ifNotEmpty: [ entries := slantedLikeFont ].
	weight := (weightTranslator at: aBlFont fontWeight) value.
	^ manager faceAt: (entries values detectMin: [ :entry | (entry weightValue - weight) abs ])
]

{ #category : #converting }
BAFontConverter >> faceFor: aBlFont [

	^ AeFontManager globalInstance
		  detectFamilyName: aBlFont familyName
		  slant: (slantTranslator at: aBlFont fontSlant)
		  weight: (weightTranslator at: aBlFont fontWeight)
		  stretch: (stretchTranslator at: aBlFont fontStretch)
		  ifNone: [ self closestFaceFor: aBlFont ]
]

{ #category : #initialization }
BAFontConverter >> initialize [

	super initialize.

	slantTranslator := IdentityDictionary new
		at: BlFontSlant normal put: AeFontSlant normal;
		at: BlFontSlant italic put: AeFontSlant italic;
		at: BlFontSlant oblique put: AeFontSlant oblique;
		yourself.
	stretchTranslator := IdentityDictionary new
		at: BlFontStretch ultraCondensed put: AeFontStretch ultraCondensed;
		at: BlFontStretch extraCondensed put: AeFontStretch extraCondensed;
		at: BlFontStretch condensed put: AeFontStretch condensed;
		at: BlFontStretch semiCondensed put: AeFontStretch semiCondensed;
		at: BlFontStretch normal put: AeFontStretch normal; 
		at: BlFontStretch semiExpanded put: AeFontStretch semiExpanded;
		at: BlFontStretch expanded put: AeFontStretch expanded;
		at: BlFontStretch extraExpanded put: AeFontStretch extraExpanded;
		at: BlFontStretch ultraExpanded put: AeFontStretch ultraExpanded;
		yourself.
	weightTranslator := IdentityDictionary new
		at: BlFontWeight thin put: AeFontWeight thin;
		at: BlFontWeight extraLight put: AeFontWeight extraLight;
		at: BlFontWeight light put: AeFontWeight light;
		at: BlFontWeight normal put: AeFontWeight normal;
		at: BlFontWeight medium put: AeFontWeight medium;
		at: BlFontWeight semiBold put: AeFontWeight semiBold;
		at: BlFontWeight bold put: AeFontWeight bold;
		at: BlFontWeight extraBold put: AeFontWeight extraBold;
		at: BlFontWeight black put: AeFontWeight black;
		yourself.

]
