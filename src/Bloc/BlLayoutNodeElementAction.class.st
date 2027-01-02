"
I am an action that a layout pushes on a child node to run it later on the real element.
`BlNodeBasedLayout` sends me `#measured:element:` once the children are measured. My methods do nothing by default.
"
Class {
	#name : #BlLayoutNodeElementAction,
	#superclass : #Object,
	#category : #'Bloc-Layouts-Model'
}

{ #category : #evaluating }
BlLayoutNodeElementAction >> laidOut: aChildNode element: anElement [
]

{ #category : #evaluating }
BlLayoutNodeElementAction >> measured: aChildNode element: anElement [
]
