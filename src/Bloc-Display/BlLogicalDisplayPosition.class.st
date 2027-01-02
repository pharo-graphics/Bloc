"
I am a position in logical points, which do not depend on the density of the display. I convert myself to a `BlPhysicalDisplayPosition` by multiplying my coordinates by a scale factor.
"
Class {
	#name : #BlLogicalDisplayPosition,
	#superclass : #BlDisplayPosition,
	#category : #'Bloc-Display-Geometry'
}

{ #category : #'api - converting' }
BlLogicalDisplayPosition >> asLogical: aScaleFactor [

	^ self
]

{ #category : #'api - converting' }
BlLogicalDisplayPosition >> asPhysical: aScaleFactor [

	| aX aY |
	
	(aScaleFactor <= 0 or: [ aScaleFactor isInfinite ])
		ifTrue: [ (BlWrongScaleFactor scaleFactor: aScaleFactor) signal ].

	aX := self x * aScaleFactor.
	aY := self y * aScaleFactor.

	^ BlPhysicalDisplayPosition x: aX y: aY
]
