"
I am the receiver for a given element, which can be a sibling or any other element.

## Variables

### Instance variables

- **element** (`BlElement`): the element on which the anchors are taken.
"
Class {
	#name : #BlAnchorExplicitReceiver,
	#superclass : #BlAnchorReceiver,
	#instVars : [
		'element'
	],
	#category : #'Bloc-Layout-Anchor'
}

{ #category : #'instance creation' }
BlAnchorExplicitReceiver class >> element: anElement [

	^ self new
		  element: anElement;
		  yourself
]

{ #category : #accessing }
BlAnchorExplicitReceiver >> element [

	^ element
]

{ #category : #accessing }
BlAnchorExplicitReceiver >> element: anElement [

	element := anElement
]
