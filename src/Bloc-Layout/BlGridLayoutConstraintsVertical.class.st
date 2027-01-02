"
I choose the rows of a child in a `BlGridLayout`, and its alignment in them: top, center or bottom.
"
Class {
	#name : #BlGridLayoutConstraintsVertical,
	#superclass : #BlGridLayoutConstraintsAxis,
	#category : #'Bloc-Layout-Grid'
}

{ #category : #alignment }
BlGridLayoutConstraintsVertical >> alignBottom [
	self specAlignment: BlGridAlignment bottom
]

{ #category : #alignment }
BlGridLayoutConstraintsVertical >> alignCenter [
	self specAlignment: BlGridAlignment center
]

{ #category : #alignment }
BlGridLayoutConstraintsVertical >> alignTop [
	self specAlignment: BlGridAlignment top
]
