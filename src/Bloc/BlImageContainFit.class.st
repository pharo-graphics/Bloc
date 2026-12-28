"
I show the whole image, as large as the element allows, without deforming it. I leave a space on two sides when the element does not have the proportions of the image.
"
Class {
	#name : #BlImageContainFit,
	#superclass : #BlImageFit,
	#category : #'Bloc-Basic-Image'
}

{ #category : #scaling }
BlImageContainFit >> scaleForRatio: aPoint [

	^ aPoint min asPoint
]
