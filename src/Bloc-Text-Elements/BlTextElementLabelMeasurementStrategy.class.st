"
I take the exact rendered width of the paragraph, without the spaces at the ends of the text.
My height is the ascent plus the descent of the font, so it does not depend on the characters.
"
Class {
	#name : #BlTextElementLabelMeasurementStrategy,
	#superclass : #BlTextElementMeasurementStrategy,
	#category : #'Bloc-Text-Elements-Measurement'
}

{ #category : #measuring }
BlTextElementLabelMeasurementStrategy >> boundsOf: aParagraph [

	| aMeasuredWidth aMeasuredHeight |

	aMeasuredWidth := aParagraph width.
	aMeasuredHeight := (aParagraph ascent abs + aParagraph descent).

	^ BlBounds origin: 0.0@0.0 extent: aMeasuredWidth @ aMeasuredHeight
]
