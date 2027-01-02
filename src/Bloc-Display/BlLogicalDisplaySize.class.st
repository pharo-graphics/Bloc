"
I am a size in logical points, which do not depend on the density of the display. I convert myself to a `BlPhysicalDisplaySize` by multiplying my width and height by a scale factor.
"
Class {
	#name : #BlLogicalDisplaySize,
	#superclass : #BlDisplaySize,
	#category : #'Bloc-Display-Geometry'
}

{ #category : #'api - converting' }
BlLogicalDisplaySize >> asLogical: aScaleFactor [

	^ self
]

{ #category : #'api - converting' }
BlLogicalDisplaySize >> asPhysical: aScaleFactor [

	| aWidth aHeight |
	
	(aScaleFactor <= 0 or: [ aScaleFactor isInfinite ])
		ifTrue: [ (BlWrongScaleFactor scaleFactor: aScaleFactor) signal ].

	aWidth := self width * aScaleFactor.
	aHeight := self height * aScaleFactor.

	^ BlPhysicalDisplaySize width: aWidth height: aHeight
]
