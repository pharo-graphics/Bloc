"
I represent the place from which `BlFocusFinder` starts its search. I answer the bounds of this place in the root element, and the element to use as the current focus.
"
Class {
	#name : #BlFocusFinderReference,
	#superclass : #Object,
	#category : #'Bloc-FocusFinder-Core'
}

{ #category : #testing }
BlFocusFinderReference class >> isAbstract [

	^ self == BlFocusFinderReference
]

{ #category : #'api - focus' }
BlFocusFinderReference >> focusBoundsIn: anElement [
	"Answer a Rectangle."
	
	^ self subclassResponsibility
]

{ #category : #'api - focus' }
BlFocusFinderReference >> focusElementIn: anElement [
	"Return a 'current' focused BlElement which should be used a reference"

	^ self subclassResponsibility
]

{ #category : #accessing }
BlFocusFinderReference >> name [

	^ 'Uknown'
]
