"
I am sent after a layout that changed the bounds of the children of a scrollable element. `BlScrollableElement` sends me after each of these layouts, and `BlInfiniteElement` only when the range of its visible items also changed.
"
Class {
	#name : #BlBoundsHasChangedDuringScrollingEvent,
	#superclass : #BlEvent,
	#category : #'Bloc-Infinite-Events'
}

{ #category : #sending }
BlBoundsHasChangedDuringScrollingEvent >> sendTo: anObject [

	anObject boundsHasChangedDuringScrollingEvent: self
]
