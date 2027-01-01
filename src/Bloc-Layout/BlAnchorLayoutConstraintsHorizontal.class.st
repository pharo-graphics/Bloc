"
I am the horizontal axis of `BlAnchorLayoutConstraints`. My breadth is the width of the element, and I create the anchors of this width and of the horizontal center.
"
Class {
	#name : #BlAnchorLayoutConstraintsHorizontal,
	#superclass : #BlLayoutConstraintsAxis,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #'anchor creation' }
BlAnchorLayoutConstraintsHorizontal >> breadthAnchor [

	^ BlElementWidthAnchor new
]

{ #category : #'anchor creation' }
BlAnchorLayoutConstraintsHorizontal >> centerAnchor [

	^ BlElementHorizontalCenterAnchor new
]
