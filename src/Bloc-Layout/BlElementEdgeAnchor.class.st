"
I am an anchor on an edge of an element. My value is a number, so I move a child along one axis only, without changing its size.
"
Class {
	#name : #BlElementEdgeAnchor,
	#superclass : #BlElementGeometryAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #testing }
BlElementEdgeAnchor class >> isAbstract [

	^ self == BlElementEdgeAnchor
]
