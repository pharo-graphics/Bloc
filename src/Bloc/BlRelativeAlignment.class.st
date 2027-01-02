"
I am the abstract superclass of the alignments that do not say their axis: start, middle and end.
`oriented:` converts me to a horizontal or vertical alignment for a layout orientation.
"
Class {
	#name : #BlRelativeAlignment,
	#superclass : #BlElementAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #factory }
BlRelativeAlignment class >> horizontal [
	^ self subclassResponsibility
]

{ #category : #'class initialization' }
BlRelativeAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #testing }
BlRelativeAlignment class >> isAbstract [

	^ self == BlRelativeAlignment
]

{ #category : #factory }
BlRelativeAlignment class >> oriented: aBlLayoutOrientation [
	^ aBlLayoutOrientation of: self
]

{ #category : #factory }
BlRelativeAlignment class >> vertical [
	^ self subclassResponsibility
]

{ #category : #factory }
BlRelativeAlignment >> horizontal [
	^ self class horizontal
]

{ #category : #factory }
BlRelativeAlignment >> oriented: aBlLayoutOrientation [
	^ self class oriented: aBlLayoutOrientation
]

{ #category : #factory }
BlRelativeAlignment >> vertical [
	^ self class vertical
]
