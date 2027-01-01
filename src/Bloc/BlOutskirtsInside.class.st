"
I draw the border inside the geometry, so it does not make the element look bigger.
"
Class {
	#name : #BlOutskirtsInside,
	#superclass : #BlOutskirts,
	#category : #'Bloc-Basic-Border'
}

{ #category : #'visual bounds' }
BlOutskirtsInside >> strokedBounds: aBlBounds of: anElement [

	^ anElement geometry strokedBoundsInside: aBlBounds of: anElement
]

{ #category : #testing }
BlOutskirtsInside >> wantsLayerOn: anElement [
	"Return true if background and border should be rendered on a separate layer,
	false otherwise"
	
	^ anElement border isVisible
]
