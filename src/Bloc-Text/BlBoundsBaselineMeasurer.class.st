"
I place the baseline of a paragraph from its rendered bounds, so that the top left rendered pixel is at the origin.
`BlTextElement>>#tightMeasurement` uses me.
Unlike the measurers based on the ascent, my result depends on the characters of the text.
"
Class {
	#name : #BlBoundsBaselineMeasurer,
	#superclass : #BlTextParagraphBaselineMeasurer,
	#category : #'Bloc-Text-Text-Paragraph'
}

{ #category : #baseline }
BlBoundsBaselineMeasurer >> computedBaseline: aTextParagraph [
	<return: #Point>

	^ aTextParagraph left negated @ aTextParagraph top negated
]
