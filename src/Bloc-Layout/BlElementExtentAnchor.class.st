"
I am the anchor on the extent of an element. I change the width and the height of a child and keep its origin.
"
Class {
	#name : #BlElementExtentAnchor,
	#superclass : #BlElementGeometryAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlElementExtentAnchor >> appliedOnRectangle: aRectangle withValue: aValue [

	^ BlBounds origin: aRectangle origin extent: aValue
]

{ #category : #testing }
BlElementExtentAnchor >> isMeasurement [

	^ true
]

{ #category : #applying }
BlElementExtentAnchor >> valueInBounds: aBounds [

	^ aBounds extent
]
