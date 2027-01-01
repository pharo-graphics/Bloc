"
I am the alignment on the start of an axis that is not known yet.
I become the top on the vertical axis, and the start on the horizontal one.
"
Class {
	#name : #BlStartAlignment,
	#superclass : #BlRelativeAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #factory }
BlStartAlignment class >> horizontal [
	^ BlHorizontalAlignment start
]

{ #category : #'class initialization' }
BlStartAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #factory }
BlStartAlignment class >> vertical [
	^ BlVerticalAlignment top
]
