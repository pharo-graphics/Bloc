"
I describe where a child of a `BlRelativeLayout` goes relatively to its anchor.
I answer the translation that moves the child there. By default there is none.
"
Class {
	#name : #BlRelativeLayoutPosition,
	#superclass : #Object,
	#category : #'Bloc-Layout-Relative'
}

{ #category : #testing }
BlRelativeLayoutPosition >> isUndefined [
	^ false
]

{ #category : #translation }
BlRelativeLayoutPosition >> translationOf: aBounds relativeTo: anAnchorBounds [
	^ 0@0
]
