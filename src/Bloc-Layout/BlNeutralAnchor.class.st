"
I am an anchor with a fixed value, which does not depend on the bounds of an element. Applied to a child, I change nothing.

## Variables

### Instance variables

- **neutralValue** (`Object`): the value I answer. It can be `nil`.
"
Class {
	#name : #BlNeutralAnchor,
	#superclass : #BlElementGeometryAnchor,
	#instVars : [
		'neutralValue'
	],
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #applying }
BlNeutralAnchor >> appliedOnRectangle: aRectangle withValue: aValue [

	^ aRectangle
]

{ #category : #accessing }
BlNeutralAnchor >> neutralValue [

	^ neutralValue
]

{ #category : #accessing }
BlNeutralAnchor >> neutralValue: anObject [

	neutralValue := anObject
]

{ #category : #applying }
BlNeutralAnchor >> valueInBounds: aBounds [

	^ neutralValue
]
