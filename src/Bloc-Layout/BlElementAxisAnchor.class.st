"
I am an anchor whose value is a number along one axis without being an edge: a width, a height or one coordinate of the center.
"
Class {
	#name : #BlElementAxisAnchor,
	#superclass : #BlElementGeometryAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #testing }
BlElementAxisAnchor class >> isAbstract [

	^ self == BlElementAxisAnchor
]
