"
I am the flexibility of a group of cells that must keep the size of its elements.
Combined with any other flexibility, I win.
"
Class {
	#name : #BlGridInflexible,
	#superclass : #BlGridFlexibility,
	#category : #'Bloc-Layout-Grid-Utilities'
}

{ #category : #comparing }
BlGridInflexible >> and: aFlexibility [
	aFlexibility andInflexible: self
]

{ #category : #comparing }
BlGridInflexible >> andCanStretch: aFlexibility [
	^ self
]

{ #category : #comparing }
BlGridInflexible >> andInflexible: aFlexibility [
	^ self
]
