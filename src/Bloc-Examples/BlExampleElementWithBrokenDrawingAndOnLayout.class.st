"
I am an element with broken drawing and `onLayout:context:` methods
"
Class {
	#name : #BlExampleElementWithBrokenDrawingAndOnLayout,
	#superclass : #BlElement,
	#category : #'Bloc-Examples-Errors'
}

{ #category : #drawing }
BlExampleElementWithBrokenDrawingAndOnLayout >> aeDrawOn: aeCanvas [

	1/0
]

{ #category : #layout }
BlExampleElementWithBrokenDrawingAndOnLayout >> onLayout: aBounds context: aBlElementBoundsUpdater [
	#() at: 1
]
