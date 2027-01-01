"
I am an anchor on the bounds of an element. My receiver says which element: the child, its parent or a given one.

## Variables

### Instance variables

- **receiver** (`BlAnchorReceiver`): gives my element, the child by default.
"
Class {
	#name : #BlElementGeometryAnchor,
	#superclass : #BlAnchor,
	#instVars : [
		'receiver'
	],
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #testing }
BlElementGeometryAnchor class >> isAbstract [

	^ self == BlElementGeometryAnchor
]

{ #category : #applying }
BlElementGeometryAnchor >> checkInParent: anElement forChild: aChild [

	receiver := receiver inParent: anElement forChild: aChild
]

{ #category : #accessing }
BlElementGeometryAnchor >> element [
	self assert: receiver element isNotNil.
	^ receiver element
]

{ #category : #accessing }
BlElementGeometryAnchor >> element: anElement [

	receiver := BlAnchorExplicitReceiver new
		            element: anElement;
		            yourself
]

{ #category : #initialization }
BlElementGeometryAnchor >> initialize [ 

	super initialize.
	receiver := BlAnchorChildReceiver new
]

{ #category : #accessing }
BlElementGeometryAnchor >> receiver [

	^ receiver
]

{ #category : #accessing }
BlElementGeometryAnchor >> receiver: anAnchorReceiver [

	receiver := anAnchorReceiver
]
