"
I am a reference given by a rectangle, for a search that does not start from a focused element. I use the root element itself as the current focus.

## Variables

### Instance variables

- **bounds** (`Rectangle`): the area from which the search starts, in the coordinates of the root element.
"
Class {
	#name : #BlFocusFinderReferenceArea,
	#superclass : #BlFocusFinderReference,
	#instVars : [
		'bounds'
	],
	#category : #'Bloc-FocusFinder-Core'
}

{ #category : #accessing }
BlFocusFinderReferenceArea >> bounds [

	^ bounds
]

{ #category : #accessing }
BlFocusFinderReferenceArea >> bounds: aRectangle [

	bounds := aRectangle
]

{ #category : #'api - focus' }
BlFocusFinderReferenceArea >> focusBoundsIn: anElement [
	
	^ bounds
]

{ #category : #'api - focus' }
BlFocusFinderReferenceArea >> focusElementIn: anElement [
	"Return a 'current' focused element which should be used a reference"

	^ anElement
]

{ #category : #accessing }
BlFocusFinderReferenceArea >> name [

	^ 'area'
]
