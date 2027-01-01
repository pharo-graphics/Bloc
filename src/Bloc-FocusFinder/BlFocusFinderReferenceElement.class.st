"
I am a reference given by an element, usually the one that has the focus. I convert its focused bounds to the coordinates of the root element.

## Variables

### Instance variables

- **element** (`BlElement`): the element from which the search starts.
"
Class {
	#name : #BlFocusFinderReferenceElement,
	#superclass : #BlFocusFinderReference,
	#instVars : [
		'element'
	],
	#category : #'Bloc-FocusFinder-Core'
}

{ #category : #accessing }
BlFocusFinderReferenceElement >> element [

	^ element
]

{ #category : #accessing }
BlFocusFinderReferenceElement >> element: aBlElement [

	element := aBlElement
]

{ #category : #'api - focus' }
BlFocusFinderReferenceElement >> focusBoundsIn: anElement [
	
	^ (anElement
		localBoundsToMine: (self element focusedBounds: BlBounds new)
		fromChild: self element) asRectangle
]

{ #category : #'api - focus' }
BlFocusFinderReferenceElement >> focusElementIn: anElement [
	"Return a 'current' focused element which should be used a reference"

	^ element
]

{ #category : #accessing }
BlFocusFinderReferenceElement >> name [

	^ 'element'
]
