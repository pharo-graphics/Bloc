"
I am the anchor on the top edge of an element. I move a child vertically.
"
Class {
	#name : #BlElementTopAnchor,
	#superclass : #BlElementEdgeAnchor,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlElementTopAnchor >> appliedOnRectangle: aRectangle withValue: aValue [ 

	| x y |
	y := aValue.
	x := aRectangle left.
	^ BlBounds
		  origin: x @ y
		  corner: (x + aRectangle width) @ (y + aRectangle height)
]

{ #category : #applying }
BlElementTopAnchor >> valueInBounds: aBounds [

	^ aBounds top
]
