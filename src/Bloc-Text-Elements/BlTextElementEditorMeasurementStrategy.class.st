"
I take the advance of the paragraph as width, so the spaces at the ends of the text count.
My height is the ascent plus the descent of the font, so it does not depend on the characters.
I serve the text editors, and also `BlTextElement>>#labelMeasurement`.
"
Class {
	#name : #BlTextElementEditorMeasurementStrategy,
	#superclass : #BlTextElementMeasurementStrategy,
	#category : #'Bloc-Text-Elements-Measurement'
}

{ #category : #measuring }
BlTextElementEditorMeasurementStrategy >> boundsOf: aParagraph [

	| aMeasuredWidth aMeasuredHeight |

	aMeasuredWidth := aParagraph advance.
	aMeasuredHeight := (aParagraph ascent abs + aParagraph descent).

	^ BlBounds origin: 0.0@0.0 extent: aMeasuredWidth @ aMeasuredHeight
]
