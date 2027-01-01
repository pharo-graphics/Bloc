"
I take only the rendered characters into account, for the width and for the height.
My height depends on the characters, unlike the one of `BlTextElementLabelMeasurementStrategy` and `BlTextElementEditorMeasurementStrategy`.
I am the strategy used by default by `BlTextElement`.
"
Class {
	#name : #BlTextElementTightMeasurementStrategy,
	#superclass : #BlTextElementMeasurementStrategy,
	#category : #'Bloc-Text-Elements-Measurement'
}

{ #category : #measuring }
BlTextElementTightMeasurementStrategy >> boundsOf: aParagraph [

	| aMeasuredWidth aMeasuredHeight |

	aMeasuredWidth := aParagraph width.
	aMeasuredHeight :=aParagraph height.

	^ BlBounds origin: aParagraph left @ 0.0 extent: aMeasuredWidth @ aMeasuredHeight
]
