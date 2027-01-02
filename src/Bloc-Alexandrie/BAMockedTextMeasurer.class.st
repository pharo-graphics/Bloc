"
I replace a `BATextMeasurer` with fixed metrics: all the characters have the same size, so the result does not depend on the installed fonts.

## Variables

### Instance variables

- **ascent** (`Number`): the ascent of a span, zero or negative.
- **descent** (`Number`): the descent of a span, zero or positive.
- **glyphWidth** (`Number`): the width of a character.
- **height** (`Number`): the height of a span that is not empty.
- **measuredWidth** (`Number`): the width of the last measured span.
- **measuredHeight** (`Number`): the height of the last measured span, 0 if it is empty.
- **textOffset** (`Number`): the offset of the text, 0 by default.
"
Class {
	#name : #BAMockedTextMeasurer,
	#superclass : #BlHostTextMeasurer,
	#instVars : [
		'ascent',
		'descent',
		'glyphWidth',
		'height',
		'measuredWidth',
		'measuredHeight',
		'textOffset'
	],
	#category : #'Bloc-Alexandrie-Text-Mocked'
}

{ #category : #accessing }
BAMockedTextMeasurer >> ascent [
	<return: #Number>

	^ ascent
]

{ #category : #accessing }
BAMockedTextMeasurer >> ascent: aNumber [

	self
		assert: [ aNumber <= 0 ]
		description: [ 'Ascent must be negative' ].

	ascent := aNumber
]

{ #category : #accessing }
BAMockedTextMeasurer >> descent [
	<return: #Number>

	^ descent
]

{ #category : #accessing }
BAMockedTextMeasurer >> descent: aNumber [
	self
		assert: [ aNumber >= 0 ]
		description: [ 'Descent must be positive' ].
	
	descent := aNumber
]

{ #category : #accessing }
BAMockedTextMeasurer >> glyphWidth [
	<return: #Number>

	^ glyphWidth
]

{ #category : #accessing }
BAMockedTextMeasurer >> glyphWidth: aNumber [
	glyphWidth := aNumber
]

{ #category : #accessing }
BAMockedTextMeasurer >> height [
	^ height
]

{ #category : #accessing }
BAMockedTextMeasurer >> height: aNumber [
	height := aNumber
]

{ #category : #initialization }
BAMockedTextMeasurer >> initialize [
	super initialize.

	ascent := -11.
	descent := 4.
	height := 13.
	glyphWidth := 5.
	textOffset := 0
]

{ #category : #measurement }
BAMockedTextMeasurer >> measureTextParagraph: aBlTextParagraph [

	aBlTextParagraph measureOn: self
]

{ #category : #measurement }
BAMockedTextMeasurer >> measureTextSpan: aBlSpan [
	"Measure a given text span and return paragraph span with my fixed metrics"

	measuredWidth := aBlSpan size * self glyphWidth.
	measuredHeight := self height * aBlSpan size isZero not asBit.

	^ self newParagraphSpanFor: aBlSpan
]

{ #category : #metrics }
BAMockedTextMeasurer >> measuredHeight [
	^ measuredHeight
]

{ #category : #metrics }
BAMockedTextMeasurer >> measuredWidth [
	^ measuredWidth
]

{ #category : #'paragraph span instance creation' }
BAMockedTextMeasurer >> newParagraphSpan [

	^ BAMockedTextParagraphSpan new
]

{ #category : #accessing }
BAMockedTextMeasurer >> textOffset [
	^ textOffset
]

{ #category : #accessing }
BAMockedTextMeasurer >> textOffset: aNumber [
	textOffset := aNumber
]
