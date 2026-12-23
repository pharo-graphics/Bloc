Class {
	#name : #BlTextForegroundDefaultAttributeTest,
	#superclass : #TestCase,
	#instVars : [
		'text'
	],
	#category : #'Bloc-Text-Tests-Text-Attributes'
}

{ #category : #accessing }
BlTextForegroundDefaultAttributeTest >> colorAt: anIndex [
	"Return the color that draws the character of my text at this index"

	| builder |
	builder := BlTextFontAndStyleBuilder new.
	(text attributesAt: anIndex) do: [ :attribute | attribute applyOnFontAndStyleBuilder: builder ].
	self assert: builder hasCustomColor.
	^ builder color
]

{ #category : #running }
BlTextForegroundDefaultAttributeTest >> setUp [

	super setUp.
	text := 'text' asRopedText
]

{ #category : #tests }
BlTextForegroundDefaultAttributeTest >> testDefaultForeground [

	text defaultForeground: Color blue.
	self assert: (self colorAt: 1) equals: Color blue.

	text defaultForeground: Color green.
	self assert: (self colorAt: 1) equals: Color green
]

{ #category : #tests }
BlTextForegroundDefaultAttributeTest >> testTheForegroundOfATextWinsOverTheDefault [

	text defaultForeground: Color blue.
	text attribute: (BlTextForegroundAttribute paint: Color red) from: 1 to: 2.
	self assert: (self colorAt: 1) equals: Color red.
	self assert: (self colorAt: 3) equals: Color blue
]

{ #category : #tests }
BlTextForegroundDefaultAttributeTest >> testTheForegroundOfATextWinsOverTheDefaultAddedAfter [

	text attribute: (BlTextForegroundAttribute paint: Color red) from: 1 to: 2.
	text defaultForeground: Color blue.
	self assert: (self colorAt: 1) equals: Color red.
	self assert: (self colorAt: 3) equals: Color blue
]
