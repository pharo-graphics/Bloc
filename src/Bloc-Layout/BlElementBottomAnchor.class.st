"
I am the anchor on the bottom edge of an element. I move a child vertically.
"
Class {
	#name : #BlElementBottomAnchor,
	#superclass : #BlElementEdgeAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlElementBottomAnchor >> appliedOnRectangle: aRectangle withValue: aValue [

	| x y |
	y := aValue - aRectangle height.
	x := aRectangle left.
	^ BlBounds
		  origin: x @ y
		  corner: x + aRectangle width @ (y + aRectangle height)
]

{ #category : #applying }
BlElementBottomAnchor >> valueInBounds: aBounds [

	^ aBounds bottom
]
