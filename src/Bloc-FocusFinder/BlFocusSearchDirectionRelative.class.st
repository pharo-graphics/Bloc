"
I represent a direction that follows the reading order, backward or forward, and not a direction on the screen. The corner where the search starts depends on the layout: it changes when the layout goes from right to left.
"
Class {
	#name : #BlFocusSearchDirectionRelative,
	#superclass : #BlFocusSearchDirection,
	#category : #'Bloc-FocusFinder-Directions'
}

{ #category : #testing }
BlFocusSearchDirectionRelative class >> isAbstract [

	^ self == BlFocusSearchDirectionRelative
]
