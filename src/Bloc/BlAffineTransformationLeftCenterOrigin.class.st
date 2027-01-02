"
I am a relative transformation origin which is attached to the left center of an element.

"
Class {
	#name : #BlAffineTransformationLeftCenterOrigin,
	#superclass : #BlAffineTransformationOrigin,
	#category : #'Bloc-Basic-Transformations'
}

{ #category : #math }
BlAffineTransformationLeftCenterOrigin >> originIn: aRectangle [

	^ 0 @ (aRectangle height / 2.0)
]
