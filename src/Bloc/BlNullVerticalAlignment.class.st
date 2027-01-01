"
I am the absence of a vertical alignment: I do not move the element.
In a linear layout, each child then uses its own vertical alignment.
"
Class {
	#name : #BlNullVerticalAlignment,
	#superclass : #BlNullAlignment,
	#category : #'Bloc-Layouts-Alignment'
}

{ #category : #'class initialization' }
BlNullVerticalAlignment class >> initialize [

	self initializeSingletons
]

{ #category : #composition }
BlNullVerticalAlignment >> + aHorizontalAlignment [
	^ BlCompositeAlignment horizontal: aHorizontalAlignment vertical: self
]

{ #category : #translation }
BlNullVerticalAlignment >> translationOf: aBounds in: aContainerBounds [
	^ 0 @ 0
]
