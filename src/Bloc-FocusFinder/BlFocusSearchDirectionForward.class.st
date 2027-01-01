"
I search the next focus in the reading order. The search starts from the top left corner of the root element, or from the bottom right corner when its layout goes from right to left.
"
Class {
	#name : #BlFocusSearchDirectionForward,
	#superclass : #BlFocusSearchDirectionRelative,
	#category : #'Bloc-FocusFinder-Directions'
}

{ #category : #focus }
BlFocusSearchDirectionForward >> initFocusedBounds: aFocusedBounds root: aFocusRootElement [

	aFocusRootElement layout isRightToLeft
		ifTrue: [ aFocusedBounds
			left: aFocusRootElement width
			top: aFocusRootElement height
			right: aFocusRootElement width
			bottom: aFocusRootElement height ]
		ifFalse: [
			aFocusedBounds
				left: 0
				top: 0
				right: 0
				bottom: 0 ]
]
