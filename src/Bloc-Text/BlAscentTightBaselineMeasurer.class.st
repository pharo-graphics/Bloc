"
I put the baseline of a paragraph at the ascent of the font, and its start at the first rendered pixel, without the empty space on the left of the first character.
`BlTextElement>>#labelMeasurement` uses me, while `BlAscentLooseBaselineMeasurer` serves the editors.
"
Class {
	#name : #BlAscentTightBaselineMeasurer,
	#superclass : #BlTextParagraphBaselineMeasurer,
	#category : #'Bloc-Text-Text-Paragraph'
}

{ #category : #baseline }
BlAscentTightBaselineMeasurer >> computedBaseline: aTextParagraph [

	^ aTextParagraph left negated @ aTextParagraph ascent abs
]
