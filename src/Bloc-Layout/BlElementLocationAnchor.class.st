"
I am an anchor on a point of an element that is not a corner: its center, a point of its perimeter or a given point.
"
Class {
	#name : #BlElementLocationAnchor,
	#superclass : #BlElementGeometryAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #testing }
BlElementLocationAnchor class >> isAbstract [

	^ self == BlElementLocationAnchor
]
