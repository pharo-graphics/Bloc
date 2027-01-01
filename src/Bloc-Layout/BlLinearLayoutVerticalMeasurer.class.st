"
I am the `BlLinearLayoutMeasurer` of a vertical `BlLinearLayout` (a column). `BlLinearLayout>>newVerticalMeasurer` creates me.

I hold the steps of the measurement that differ for a column; see my superclass for the rest.
"
Class {
	#name : #BlLinearLayoutVerticalMeasurer,
	#superclass : #BlLinearLayoutMeasurer,
	#category : #'Bloc-Layout-Linear-Utilities'
}

{ #category : #measurement }
BlLinearLayoutVerticalMeasurer >> baselineMeasure [
]

{ #category : #'private - measurement' }
BlLinearLayoutVerticalMeasurer >> measureExactUsingExcessSpace: aNode [
	"Optimization: don't bother measuring children who are only laid out using excess space.
	These views will get measured later if we have space to distribute."

	totalLength := totalLength max: (totalLength + aNode marginLength).
	skippedMeasure := true
]

{ #category : #'private - measurement' }
BlLinearLayoutVerticalMeasurer >> prepareForWeightedMeasure [
	"The breadth is computed again too: #preMeasure skips the children that only use the excess space, so it counted the breadth of their last layout"

	totalLength := 0.0.
	maxBreadth := 0.0
]

{ #category : #'private - measurement' }
BlLinearLayoutVerticalMeasurer >> processBaseline: aNode breadth: aChildBreadth [
]

{ #category : #'private - measurement' }
BlLinearLayoutVerticalMeasurer >> updateTotalLengthAfterMeasuring: aNode [
	"I update the total length after measuring a given node based on its measured length and margin"

	totalLength := totalLength max: (totalLength + aNode measuredLength + aNode marginLength)
]

{ #category : #'private - measurement' }
BlLinearLayoutVerticalMeasurer >> updateTotalLengthFromLargestChild: aNode [
	"I update the total length taking into account the length of the largest child"

	totalLength := totalLength max: (totalLength + largestChildLength + aNode marginLength)
]
