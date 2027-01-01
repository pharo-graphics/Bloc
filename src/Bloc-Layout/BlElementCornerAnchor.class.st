"
I am an anchor on a corner of an element. My value is a point, so I place a child on both axes at once, without changing its size.
"
Class {
	#name : #BlElementCornerAnchor,
	#superclass : #BlElementGeometryAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #testing }
BlElementCornerAnchor class >> isAbstract [

	^ self == BlElementCornerAnchor
]
