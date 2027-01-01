"
I tie an anchor of a child to another anchor, as in `child leftAnchor on: parent rightAnchor`. I give the value of the second anchor to the first one, which answers the new bounds of the child.

## Variables

### Instance variables

- **leftHandSideAnchor** (`BlAnchor`): the anchor of the child, changed by the rule.
- **rightHandSideAnchor** (`BlAnchor`): the anchor that gives the value.
"
Class {
	#name : #BlAnchorLayoutRule,
	#superclass : #Object,
	#instVars : [
		'leftHandSideAnchor',
		'rightHandSideAnchor'
	],
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #layout }
BlAnchorLayoutRule >> appliedOnChildBounds: childBoundsRectangle inParent: anElement forChild: aChild [

	leftHandSideAnchor checkInParent: anElement forChild: aChild.
	rightHandSideAnchor checkInParent: anElement forChild: aChild.
	^ leftHandSideAnchor
		  appliedOnRectangle: childBoundsRectangle
		  withValue: (rightHandSideAnchor valueInParent: anElement)
]

{ #category : #accessing }
BlAnchorLayoutRule >> baseAnchor: anAnchor [

	leftHandSideAnchor := anAnchor
]

{ #category : #testing }
BlAnchorLayoutRule >> isMeasurement [ 

	^ leftHandSideAnchor isMeasurement 
]

{ #category : #accessing }
BlAnchorLayoutRule >> leftHHandSideAnchor [

	^ leftHandSideAnchor 
]

{ #category : #accessing }
BlAnchorLayoutRule >> leftHHandSideAnchor: anAnchor [

	leftHandSideAnchor := anAnchor
]

{ #category : #accessing }
BlAnchorLayoutRule >> leftHandSideAnchor [

	^ leftHandSideAnchor 
]

{ #category : #accessing }
BlAnchorLayoutRule >> rightHandSideAnchor: anAnchor [

	rightHandSideAnchor := anAnchor
]
