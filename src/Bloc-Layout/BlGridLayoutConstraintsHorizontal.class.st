"
I choose the columns of a child in a `BlGridLayout`, and its alignment in them: left, center or right.
"
Class {
	#name : #BlGridLayoutConstraintsHorizontal,
	#superclass : #BlGridLayoutConstraintsAxis,
	#category : #'Bloc-Layout-Grid'
}

{ #category : #alignment }
BlGridLayoutConstraintsHorizontal >> alignCenter [
	self specAlignment: BlGridAlignment center
]

{ #category : #alignment }
BlGridLayoutConstraintsHorizontal >> alignLeft [
	self specAlignment: BlGridAlignment left
]

{ #category : #alignment }
BlGridLayoutConstraintsHorizontal >> alignRight [
	self specAlignment: BlGridAlignment right
]
