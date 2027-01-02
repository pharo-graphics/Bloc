"
I am the alignment on the end of an axis that is not known yet.
I become the bottom on the vertical axis, and the end on the horizontal one.
"
Class {
	#name : #BlEndAlignment,
	#superclass : #BlRelativeAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #factory }
BlEndAlignment class >> horizontal [
	^ BlHorizontalAlignment end
]

{ #category : #'class initialization' }
BlEndAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #factory }
BlEndAlignment class >> vertical [
	^ BlVerticalAlignment bottom
]
