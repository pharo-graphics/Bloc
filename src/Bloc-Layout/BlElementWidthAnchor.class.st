"
I am the anchor on the width of an element. I change the width of a child and keep its origin and its height.
"
Class {
	#name : #BlElementWidthAnchor,
	#superclass : #BlElementAxisAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlElementWidthAnchor >> appliedOnRectangle: aRectangle withValue: aValue [

	^ BlBounds origin: aRectangle origin extent: aValue @ aRectangle height
]

{ #category : #testing }
BlElementWidthAnchor >> isMeasurement [

	^ true
]

{ #category : #applying }
BlElementWidthAnchor >> valueInBounds: aBounds [

	^ aBounds width
]
