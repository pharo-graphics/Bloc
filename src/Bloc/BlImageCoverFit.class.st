"
I cover the whole element with the image, without deforming it. The image is cropped on two sides when the element does not have its proportions.
"
Class {
	#name : #BlImageCoverFit,
	#superclass : #BlImageFit,
	#category : #'Bloc-Basic-Image'
}

{ #category : #scaling }
BlImageCoverFit >> scaleForRatio: aPoint [

	^ aPoint max asPoint
]
