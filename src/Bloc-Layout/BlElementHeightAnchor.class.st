"
I am the anchor on the height of an element. I change the height of a child and keep its origin and its width.
"
Class {
	#name : #BlElementHeightAnchor,
	#superclass : #BlElementAxisAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlElementHeightAnchor >> appliedOnRectangle: aRectangle withValue: aValue [

	^ BlBounds origin: aRectangle origin extent: aRectangle width @ aValue 
]

{ #category : #testing }
BlElementHeightAnchor >> isMeasurement [

	^ true
]

{ #category : #applying }
BlElementHeightAnchor >> valueInBounds: aBounds [

	^ aBounds height
]
