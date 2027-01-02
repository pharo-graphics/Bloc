"
I am the flexibility of a group of cells that can grow beyond the size of its elements.
Combined with another flexibility, the other one wins.
"
Class {
	#name : #BlGridCanStretch,
	#superclass : #BlGridFlexibility,
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #comparing }
BlGridCanStretch >> and: aFlexibility [
	aFlexibility andCanStretch: self
]

{ #category : #comparing }
BlGridCanStretch >> andCanStretch: aFlexibility [
	^ self
]

{ #category : #comparing }
BlGridCanStretch >> andInflexible: aFlexibility [
	^ aFlexibility
]
