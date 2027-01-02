"
I am the bounds of an element in its own coordinates.
My origin is 0 @ 0.
"
Class {
	#name : #BlElementBoundsInLocal,
	#superclass : #BlElementComputedBounds,
	#category : #'Bloc-Basic-Bounds'
}

{ #category : #'geometry bounds' }
BlElementBoundsInLocal >> inParent [
	<return: #BlElementBounds>

	^ BlElementBoundsInParent new
		originalElement: self referenceElement;
		referenceElement: self referenceElement;
		bounds: (self localBoundsToParent: self bounds copy);
		yourself
]

{ #category : #'geometry bounds' }
BlElementBoundsInLocal >> inSpace [
	<return: #BlElementBounds>

	^ BlElementBoundsInSpace new
		referenceElement: self referenceElement;
		bounds: (self localBoundsToSpace: self bounds copy);
		yourself
]
