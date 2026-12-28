"
I keep the extent of the image. It is cropped when the element is smaller.
"
Class {
	#name : #BlImageNoneFit,
	#superclass : #BlImageFit,
	#category : #'Bloc-Basic-Image'
}

{ #category : #scaling }
BlImageNoneFit >> scaleForRatio: aPoint [

	^ 1 @ 1
]
