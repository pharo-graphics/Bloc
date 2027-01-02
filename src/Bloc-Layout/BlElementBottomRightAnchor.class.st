"
I am the anchor on the bottom right corner of an element.
"
Class {
	#name : #BlElementBottomRightAnchor,
	#superclass : #BlElementCornerAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlElementBottomRightAnchor >> appliedOnRectangle: aRectangle withValue: aValue [ 

	| pt |
	pt := aValue - aRectangle extent.
	^ BlBounds
		  origin: pt
		  extent: aRectangle extent
]

{ #category : #applying }
BlElementBottomRightAnchor >> valueInBounds: aBounds [

	^ aBounds bottomRight
]
