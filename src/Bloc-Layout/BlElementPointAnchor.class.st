"
I am the anchor on a given point of an element. Applied to a child, I put its bottom right corner at the value.

## Variables

### Instance variables

- **point** (`Point`): the point, relative to the top left corner of the element.
"
Class {
	#name : #BlElementPointAnchor,
	#superclass : #BlElementLocationAnchor,
	#instVars : [
		'point'
	],
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlElementPointAnchor >> appliedOnRectangle: aRectangle withValue: aValue [ 

	| pt |
	pt := aValue - aRectangle extent.
	^ BlBounds
		  origin: pt
		  extent: aRectangle extent
]

{ #category : #accessing }
BlElementPointAnchor >> point [

	^ point
]

{ #category : #accessing }
BlElementPointAnchor >> point: aPoint [

	point := aPoint
]

{ #category : #applying }
BlElementPointAnchor >> valueInBounds: aBounds [

	^ aBounds topLeft + point
]
