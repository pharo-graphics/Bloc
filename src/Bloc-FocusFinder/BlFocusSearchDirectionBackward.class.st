"
I search the previous focus in the reading order. The search starts from the bottom right corner of the root element, or from the top left corner when its layout goes from right to left.
"
Class {
	#name : #BlFocusSearchDirectionBackward,
	#superclass : #BlFocusSearchDirectionRelative,
	#category : #'Bloc-FocusFinder-Directions'
}

{ #category : #focus }
BlFocusSearchDirectionBackward >> initFocusedBounds: aFocusedBounds root: aFocusRootElement [

	aFocusRootElement layout isRightToLeft
		ifTrue: [ 
			aFocusedBounds
				left: 0
				top: 0
				right: 0
				bottom: 0 ]
		ifFalse: [
			aFocusedBounds
				left: aFocusRootElement width
				top: aFocusRootElement height
				right: aFocusRootElement width
				bottom: aFocusRootElement height ]
]
