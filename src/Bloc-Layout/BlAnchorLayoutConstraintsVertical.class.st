"
I am the vertical axis of `BlAnchorLayoutConstraints`. My breadth is the height of the element, and I create the anchors of this height and of the vertical center.
"
Class {
	#name : #BlAnchorLayoutConstraintsVertical,
	#superclass : #BlLayoutConstraintsAxis,
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #'anchor creation' }
BlAnchorLayoutConstraintsVertical >> breadthAnchor [

	^ BlElementHeightAnchor new
]

{ #category : #'anchor creation' }
BlAnchorLayoutConstraintsVertical >> centerAnchor [

	^ BlElementVerticalCenterAnchor new
]
